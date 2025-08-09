import { LiveTestHelper } from '../helpers';
// eslint-disable-next-line @typescript-eslint/no-var-requires
const { io } = require('socket.io-client');

describe('Channel WebSocket Real-Time Updates - Live Application (e2e)', () => {
  let testHelper: LiveTestHelper;
  let org1AdminToken: string;
  let org2AdminToken: string;
  let org1UserToken: string;
  let org1Id: string;
  let org2Id: string;
  let org1UserId: string;
  let org2UserId: string;

  beforeAll(async () => {
    testHelper = new LiveTestHelper();

    // Login as Org 1 Admin
    const org1AdminTokens = await testHelper.loginAsOrg1Admin();
    org1AdminToken = org1AdminTokens.accessToken;
    expect(org1AdminToken).toBeDefined();

    // Login as Org 2 Admin
    const org2AdminTokens = await testHelper.loginAsOrg2Admin();
    org2AdminToken = org2AdminTokens.accessToken;
    expect(org2AdminToken).toBeDefined();

    // Login as Org 1 User
    const org1UserTokens = await testHelper.loginAsOrg1User();
    org1UserToken = org1UserTokens.accessToken;
    expect(org1UserToken).toBeDefined();

    // Get organization IDs and user IDs
    const org1MeResponse = await testHelper
      .makeAuthenticatedRequest('get', '/auth/me', org1AdminToken)
      .expect(200);

    const org2MeResponse = await testHelper
      .makeAuthenticatedRequest('get', '/auth/me', org2AdminToken)
      .expect(200);

    const org1UserMeResponse = await testHelper
      .makeAuthenticatedRequest('get', '/auth/me', org1UserToken)
      .expect(200);

    org1Id = org1MeResponse.body.organizationId;
    org2Id = org2MeResponse.body.organizationId;
    org1UserId = org1UserMeResponse.body.id;
    org2UserId = org2MeResponse.body.id;

    expect(org1Id).toBeDefined();
    expect(org2Id).toBeDefined();
    expect(org1UserId).toBeDefined();
    expect(org2UserId).toBeDefined();
  });

  describe('WebSocket Connection and Authentication', () => {
    let wsClient: any;

    afterEach(() => {
      if (wsClient && wsClient.connected) {
        wsClient.disconnect();
      }
    });

    it('should establish WebSocket connection with valid JWT token', (done) => {
      wsClient = io('http://localhost:3000/channels', {
        auth: {
          token: org1AdminToken,
        },
      });

      wsClient.on('connect', () => {
        expect(wsClient.connected).toBe(true);
        done();
      });

      wsClient.on('connect_error', (error: any) => {
        done(new Error(`Connection failed: ${error.message}`));
      });
    });

    it('should reject connection with invalid JWT token', (done) => {
      wsClient = io('http://localhost:3000/channels', {
        auth: {
          token: 'invalid-token-here',
        },
      });

      wsClient.on('connect', () => {
        done(new Error('Should not connect with invalid token'));
      });

      wsClient.on('connect_error', (error: any) => {
        expect(error).toBeDefined();
        done();
      });
    });

    it('should reject connection without JWT token', (done) => {
      wsClient = io('http://localhost:3000/channels');

      wsClient.on('connect', () => {
        done(new Error('Should not connect without token'));
      });

      wsClient.on('connect_error', (error: any) => {
        expect(error).toBeDefined();
        done();
      });
    });
  });

  describe('Channel Room Management', () => {
    let websocketChannelId: string;
    let wsClient: any;

    beforeAll(async () => {
      // Create a dedicated channel for WebSocket testing
      const uniqueData = testHelper.generateUniqueTestData('ws-channel');
      const newChannel = {
        name: uniqueData.subdomain,
        description: 'Channel for WebSocket testing',
      };

      const response = await testHelper
        .makeAuthenticatedRequest(
          'post',
          '/channels',
          org1AdminToken,
          newChannel,
        )
        .expect(201);

      websocketChannelId = response.body.id;

      // Add org1 user to the channel
      await testHelper
        .makeAuthenticatedRequest(
          'post',
          `/channels/${websocketChannelId}/users`,
          org1AdminToken,
          { userIds: [org1UserId] },
        )
        .expect(201);
    });

    afterAll(async () => {
      // Clean up the WebSocket test channel
      if (websocketChannelId) {
        await testHelper
          .makeAuthenticatedRequest(
            'delete',
            `/channels/${websocketChannelId}`,
            org1AdminToken,
          )
          .expect(204);
      }
    });

    beforeEach((done) => {
      // Connect client for each test
      wsClient = io('http://localhost:3000/channels', {
        auth: {
          token: org1UserToken,
        },
      });

      wsClient.on('connect', () => {
        done();
      });

      wsClient.on('connect_error', (error: any) => {
        done(new Error(`Connection failed: ${error.message}`));
      });
    });

    afterEach(() => {
      if (wsClient && wsClient.connected) {
        wsClient.disconnect();
      }
    });

    it('should allow channel member to join channel room', (done) => {
      wsClient.emit('joinChannel', { channelId: websocketChannelId });

      wsClient.on('joinedChannel', (response: any) => {
        expect(response).toMatchObject({
          success: true,
          message: 'Joined channel successfully',
          channelId: websocketChannelId,
        });
        expect(response.timestamp).toBeDefined();
        done();
      });

      wsClient.on('error', (error: any) => {
        done(new Error(`Join failed: ${error.message}`));
      });
    });

    it('should reject non-member from joining channel room', (done) => {
      // Create a channel that user is not a member of
      const testNonMemberChannel = async () => {
        const uniqueData = testHelper.generateUniqueTestData('non-member-channel');
        const newChannel = {
          name: uniqueData.subdomain,
          description: 'Channel user is not a member of',
        };

        const response = await testHelper
          .makeAuthenticatedRequest(
            'post',
            '/channels',
            org1AdminToken,
            newChannel,
          )
          .expect(201);

        const nonMemberChannelId = response.body.id;

        wsClient.emit('joinChannel', { channelId: nonMemberChannelId });

        wsClient.on('joinedChannel', () => {
          done(new Error('Should not join non-member channel'));
        });

        wsClient.on('error', (error: any) => {
          expect(error).toMatchObject({
            error: 'FORBIDDEN',
            message: 'You are not a member of this channel',
          });

          // Clean up the test channel
          testHelper
            .makeAuthenticatedRequest(
              'delete',
              `/channels/${nonMemberChannelId}`,
              org1AdminToken,
            )
            .then(() => done())
            .catch(done);
        });
      };

      testNonMemberChannel().catch(done);
    });

    it('should allow leaving a channel room', (done) => {
      // First join the channel
      wsClient.emit('joinChannel', { channelId: websocketChannelId });

      wsClient.on('joinedChannel', () => {
        // Then leave it
        wsClient.emit('leaveChannel', { channelId: websocketChannelId });
      });

      wsClient.on('leftChannel', (response) => {
        expect(response).toMatchObject({
          success: true,
          message: 'Left channel successfully',
          channelId: websocketChannelId,
        });
        expect(response.timestamp).toBeDefined();
        done();
      });

      wsClient.on('error', (error: any) => {
        done(new Error(`Leave failed: ${error.message}`));
      });
    });

    it('should handle invalid channel ID gracefully', (done) => {
      const invalidChannelId = '123e4567-e89b-12d3-a456-426614174000';
      
      wsClient.emit('joinChannel', { channelId: invalidChannelId });

      wsClient.on('joinedChannel', () => {
        done(new Error('Should not join invalid channel'));
      });

      wsClient.on('error', (error: any) => {
        expect(error).toMatchObject({
          error: 'FORBIDDEN',
          message: 'You are not a member of this channel',
        });
        done();
      });
    });
  });

  describe('Real-Time Message Broadcasting', () => {
    let websocketChannelId: string;
    let wsClient1: any;
    let wsClient2: any;

    beforeAll(async () => {
      // Create a dedicated channel for message broadcasting tests
      const uniqueData = testHelper.generateUniqueTestData('msg-broadcast-channel');
      const newChannel = {
        name: uniqueData.subdomain,
        description: 'Channel for message broadcasting testing',
      };

      const response = await testHelper
        .makeAuthenticatedRequest(
          'post',
          '/channels',
          org1AdminToken,
          newChannel,
        )
        .expect(201);

      websocketChannelId = response.body.id;

      // Add org1 user to the channel
      await testHelper
        .makeAuthenticatedRequest(
          'post',
          `/channels/${websocketChannelId}/users`,
          org1AdminToken,
          { userIds: [org1UserId] },
        )
        .expect(201);
    });

    afterAll(async () => {
      // Clean up the WebSocket test channel
      if (websocketChannelId) {
        await testHelper
          .makeAuthenticatedRequest(
            'delete',
            `/channels/${websocketChannelId}`,
            org1AdminToken,
          )
          .expect(204);
      }
    });

    beforeEach((done) => {
      let connectionsReady = 0;
      const checkReady = () => {
        connectionsReady++;
        if (connectionsReady === 2) done();
      };

      // Connect two clients to test broadcasting
      wsClient1 = io('http://localhost:3000/channels', {
        auth: {
          token: org1AdminToken, // Admin user
        },
      });

      wsClient2 = io('http://localhost:3000/channels', {
        auth: {
          token: org1UserToken, // Regular user (channel member)
        },
      });

      wsClient1.on('connect', checkReady);
      wsClient2.on('connect', checkReady);

      wsClient1.on('connect_error', (error) => {
        done(new Error(`Client 1 connection failed: ${error.message}`));
      });

      wsClient2.on('connect_error', (error) => {
        done(new Error(`Client 2 connection failed: ${error.message}`));
      });
    });

    afterEach(() => {
      if (wsClient1 && wsClient1.connected) {
        wsClient1.disconnect();
      }
      if (wsClient2 && wsClient2.connected) {
        wsClient2.disconnect();
      }
    });

    it('should broadcast new message to all channel members', (done) => {
      let client1Joined = false;
      let client2Joined = false;
      let messageReceived = false;

      const testMessage = 'Hello from WebSocket test!';

      // Join both clients to the channel
      wsClient1.emit('joinChannel', { channelId: websocketChannelId });
      wsClient2.emit('joinChannel', { channelId: websocketChannelId });

      wsClient1.on('joinedChannel', () => {
        client1Joined = true;
        if (client2Joined) {
          triggerMessageSend();
        }
      });

      wsClient2.on('joinedChannel', () => {
        client2Joined = true;
        if (client1Joined) {
          triggerMessageSend();
        }
      });

      const triggerMessageSend = () => {
        // Send message via REST API to trigger WebSocket event
        testHelper
          .makeAuthenticatedRequest(
            'post',
            `/channels/${websocketChannelId}/messages`,
            org1UserToken,
            { content: testMessage },
          )
          .expect(201)
          .catch(done);
      };

      // Listen for new message events on both clients
      wsClient1.on('newMessage', (eventData) => {
        expect(eventData).toMatchObject({
          eventType: 'new_message',
          channelId: websocketChannelId,
          message: {
            content: testMessage,
            channelId: websocketChannelId,
            userId: org1UserId,
          },
        });
        expect(eventData.message.id).toBeDefined();
        expect(eventData.message.createdAt).toBeDefined();
        expect(eventData.message.user).toMatchObject({
          id: org1UserId,
          firstName: 'Alpha',
          lastName: 'User',
        });
        expect(eventData.timestamp).toBeDefined();

        if (!messageReceived) {
          messageReceived = true;
          done();
        }
      });

      wsClient2.on('newMessage', (eventData) => {
        expect(eventData.eventType).toBe('new_message');
        expect(eventData.channelId).toBe(websocketChannelId);
        expect(eventData.message.content).toBe(testMessage);
      });

      // Handle errors
      wsClient1.on('error', (error) => {
        done(new Error(`Client 1 error: ${error.message || JSON.stringify(error)}`));
      });

      wsClient2.on('error', (error) => {
        done(new Error(`Client 2 error: ${error.message || JSON.stringify(error)}`));
      });

      // Timeout the test after 15 seconds
      setTimeout(() => {
        if (!messageReceived) {
          done(new Error('Timeout: New message event not received within 15 seconds'));
        }
      }, 15000);
    });

    it('should only send message events to channel members', (done) => {
      let unauthorizedEventReceived = false;
      let timeoutReached = false;

      // Create a channel that wsClient2 (org1User) is not a member of
      const testSecureMessaging = async () => {
        const uniqueData = testHelper.generateUniqueTestData('secure-msg-channel');
        const newChannel = {
          name: uniqueData.subdomain,
          description: 'Secure channel for message testing',
        };

        const channelResponse = await testHelper
          .makeAuthenticatedRequest(
            'post',
            '/channels',
            org1AdminToken,
            newChannel,
          )
          .expect(201);

        const secureChannelId = channelResponse.body.id;

        // wsClient2 connects but should not receive events from secure channel
        wsClient2.on('newMessage', (eventData) => {
          if (eventData.channelId === secureChannelId) {
            unauthorizedEventReceived = true;
            done(new Error('Received message event from non-member channel'));
          }
        });

        // Send a message to the secure channel as admin
        testHelper
          .makeAuthenticatedRequest(
            'post',
            `/channels/${secureChannelId}/messages`,
            org1AdminToken,
            { content: 'Secret message' },
          )
          .expect(201)
          .then(() => {
            // Wait 3 seconds to ensure no unauthorized events are received
            setTimeout(() => {
              timeoutReached = true;
              if (!unauthorizedEventReceived) {
                // Test passed - no unauthorized events received
                testHelper
                  .makeAuthenticatedRequest(
                    'delete',
                    `/channels/${secureChannelId}`,
                    org1AdminToken,
                  )
                  .expect(204)
                  .then(() => done())
                  .catch(done);
              }
            }, 3000);
          })
          .catch(done);
      };

      testSecureMessaging().catch(done);
    });
  });

  describe('Real-Time Membership Events', () => {
    let websocketChannelId: string;
    let wsClient: any;

    beforeAll(async () => {
      // Create a dedicated channel for membership event testing
      const uniqueData = testHelper.generateUniqueTestData('membership-events-channel');
      const newChannel = {
        name: uniqueData.subdomain,
        description: 'Channel for membership event testing',
      };

      const response = await testHelper
        .makeAuthenticatedRequest(
          'post',
          '/channels',
          org1AdminToken,
          newChannel,
        )
        .expect(201);

      websocketChannelId = response.body.id;

      // Add org1 user to the channel initially
      await testHelper
        .makeAuthenticatedRequest(
          'post',
          `/channels/${websocketChannelId}/users`,
          org1AdminToken,
          { userIds: [org1UserId] },
        )
        .expect(201);
    });

    afterAll(async () => {
      // Clean up the WebSocket test channel
      if (websocketChannelId) {
        await testHelper
          .makeAuthenticatedRequest(
            'delete',
            `/channels/${websocketChannelId}`,
            org1AdminToken,
          )
          .expect(204);
      }
    });

    beforeEach((done) => {
      // Connect admin client for membership event testing
      wsClient = io('http://localhost:3000/channels', {
        auth: {
          token: org1AdminToken,
        },
      });

      wsClient.on('connect', () => {
        // Join the channel to receive events
        wsClient.emit('joinChannel', { channelId: websocketChannelId });
      });

      wsClient.on('joinedChannel', () => {
        done();
      });

      wsClient.on('connect_error', (error: any) => {
        done(new Error(`Connection failed: ${error.message}`));
      });
    });

    afterEach(() => {
      if (wsClient && wsClient.connected) {
        wsClient.disconnect();
      }
    });

    it('should broadcast user joined event when user is added to channel', (done) => {
      let eventReceived = false;

      // Listen for user joined events
      wsClient.on('userJoined', (eventData) => {
        expect(eventData).toMatchObject({
          eventType: 'user_joined',
          channelId: websocketChannelId,
        });
        expect(eventData.user).toMatchObject({
          firstName: expect.any(String),
          lastName: expect.any(String),
          email: expect.any(String),
        });
        expect(eventData.timestamp).toBeDefined();

        if (!eventReceived) {
          eventReceived = true;
          done();
        }
      });

      // Remove and re-add the user to trigger the event
      testHelper
        .makeAuthenticatedRequest(
          'delete',
          `/channels/${websocketChannelId}/users/${org1UserId}`,
          org1AdminToken,
        )
        .expect(204)
        .then(() => {
          return testHelper
            .makeAuthenticatedRequest(
              'post',
              `/channels/${websocketChannelId}/users`,
              org1AdminToken,
              { userIds: [org1UserId] },
            )
            .expect(201);
        })
        .catch(done);

      wsClient.on('error', (error: any) => {
        done(new Error(`WebSocket error: ${error.message || JSON.stringify(error)}`));
      });

      // Timeout the test
      setTimeout(() => {
        if (!eventReceived) {
          done(new Error('Timeout: User joined event not received within 10 seconds'));
        }
      }, 10000);
    });

    it('should broadcast user left event when user is removed from channel', (done) => {
      let eventReceived = false;

      // Listen for user left events
      wsClient.on('userLeft', (eventData) => {
        expect(eventData).toMatchObject({
          eventType: 'user_left',
          channelId: websocketChannelId,
        });
        expect(eventData.user).toMatchObject({
          firstName: expect.any(String),
          lastName: expect.any(String),
          email: expect.any(String),
        });
        expect(eventData.timestamp).toBeDefined();

        if (!eventReceived) {
          eventReceived = true;
          // Re-add the user for cleanup
          testHelper
            .makeAuthenticatedRequest(
              'post',
              `/channels/${websocketChannelId}/users`,
              org1AdminToken,
              { userIds: [org1UserId] },
            )
            .expect(201)
            .then(() => done())
            .catch(done);
        }
      });

      // Remove a user from the channel via REST API
      testHelper
        .makeAuthenticatedRequest(
          'delete',
          `/channels/${websocketChannelId}/users/${org1UserId}`,
          org1AdminToken,
        )
        .expect(204)
        .catch(done);

      wsClient.on('error', (error: any) => {
        done(new Error(`WebSocket error: ${error.message || JSON.stringify(error)}`));
      });

      // Timeout the test
      setTimeout(() => {
        if (!eventReceived) {
          done(new Error('Timeout: User left event not received within 10 seconds'));
        }
      }, 10000);
    });
  });

  describe('Real-Time Channel Update Events', () => {
    let websocketChannelId: string;
    let wsClient: any;

    beforeAll(async () => {
      // Create a dedicated channel for update event testing
      const uniqueData = testHelper.generateUniqueTestData('update-events-channel');
      const newChannel = {
        name: uniqueData.subdomain,
        description: 'Channel for update event testing',
      };

      const response = await testHelper
        .makeAuthenticatedRequest(
          'post',
          '/channels',
          org1AdminToken,
          newChannel,
        )
        .expect(201);

      websocketChannelId = response.body.id;
    });

    afterAll(async () => {
      // Clean up the WebSocket test channel
      if (websocketChannelId) {
        await testHelper
          .makeAuthenticatedRequest(
            'delete',
            `/channels/${websocketChannelId}`,
            org1AdminToken,
          )
          .expect(204);
      }
    });

    beforeEach((done) => {
      // Connect admin client and join channel
      wsClient = io('http://localhost:3000/channels', {
        auth: {
          token: org1AdminToken,
        },
      });

      wsClient.on('connect', () => {
        wsClient.emit('joinChannel', { channelId: websocketChannelId });
      });

      wsClient.on('joinedChannel', () => {
        done();
      });

      wsClient.on('connect_error', (error: any) => {
        done(new Error(`Connection failed: ${error.message}`));
      });
    });

    afterEach(() => {
      if (wsClient && wsClient.connected) {
        wsClient.disconnect();
      }
    });

    it('should broadcast channel updated event when channel is modified', (done) => {
      let eventReceived = false;

      // Listen for channel updated events
      wsClient.on('channelUpdated', (eventData) => {
        expect(eventData).toMatchObject({
          eventType: 'channel_updated',
          channelId: websocketChannelId,
        });
        expect(eventData.channel).toMatchObject({
          id: websocketChannelId,
          name: expect.any(String),
        });
        // Status field is optional since it may not always be included
        if (eventData.channel.status) {
          expect(eventData.channel.status).toBe('active');
        }
        expect(eventData.channel.description).toContain('Updated via WebSocket test');
        expect(eventData.timestamp).toBeDefined();

        if (!eventReceived) {
          eventReceived = true;
          done();
        }
      });

      // Update the channel via REST API
      const updateData = {
        description: 'Updated via WebSocket test',
      };

      testHelper
        .makeAuthenticatedRequest(
          'put',
          `/channels/${websocketChannelId}`,
          org1AdminToken,
          updateData,
        )
        .expect(200)
        .catch(done);

      wsClient.on('error', (error: any) => {
        done(new Error(`WebSocket error: ${error.message || JSON.stringify(error)}`));
      });

      // Timeout the test
      setTimeout(() => {
        if (!eventReceived) {
          done(new Error('Timeout: Channel updated event not received within 10 seconds'));
        }
      }, 10000);
    });
  });

  describe('WebSocket Connection Management', () => {
    let wsClient: any;
    let websocketChannelId: string;

    beforeAll(async () => {
      // Create a channel for connection management testing
      const uniqueData = testHelper.generateUniqueTestData('connection-mgmt-channel');
      const newChannel = {
        name: uniqueData.subdomain,
        description: 'Channel for connection management testing',
      };

      const response = await testHelper
        .makeAuthenticatedRequest(
          'post',
          '/channels',
          org1AdminToken,
          newChannel,
        )
        .expect(201);

      websocketChannelId = response.body.id;

      // Add org1 user to the channel
      await testHelper
        .makeAuthenticatedRequest(
          'post',
          `/channels/${websocketChannelId}/users`,
          org1AdminToken,
          { userIds: [org1UserId] },
        )
        .expect(201);
    });

    afterAll(async () => {
      // Clean up the WebSocket test channel
      if (websocketChannelId) {
        await testHelper
          .makeAuthenticatedRequest(
            'delete',
            `/channels/${websocketChannelId}`,
            org1AdminToken,
          )
          .expect(204);
      }
    });

    afterEach(() => {
      if (wsClient && wsClient.connected) {
        wsClient.disconnect();
      }
    });

    it('should maintain connection state across multiple room joins/leaves', (done) => {
      let operationsCompleted = 0;
      const expectedOperations = 4; // join, leave, join again, leave again

      // Connect client
      wsClient = io('http://localhost:3000/channels', {
        auth: {
          token: org1UserToken,
        },
      });

      wsClient.on('connect', () => {
        // Perform multiple join/leave operations
        wsClient.emit('joinChannel', { channelId: websocketChannelId });
      });

      wsClient.on('joinedChannel', () => {
        operationsCompleted++;

        if (operationsCompleted === 1) {
          wsClient.emit('leaveChannel', { channelId: websocketChannelId });
        } else if (operationsCompleted === 3) {
          wsClient.emit('leaveChannel', { channelId: websocketChannelId });
        }
      });

      wsClient.on('leftChannel', () => {
        operationsCompleted++;

        if (operationsCompleted === 2) {
          wsClient.emit('joinChannel', { channelId: websocketChannelId });
        } else if (operationsCompleted === 4) {
          expect(operationsCompleted).toBe(expectedOperations);
          done();
        }
      });

      wsClient.on('error', (error: any) => {
        done(new Error(`WebSocket error: ${error.message || JSON.stringify(error)}`));
      });

      wsClient.on('connect_error', (error: any) => {
        done(new Error(`Connection failed: ${error.message}`));
      });

      // Timeout the test
      setTimeout(() => {
        if (operationsCompleted < expectedOperations) {
          done(new Error(`Timeout: Only completed ${operationsCompleted}/${expectedOperations} operations`));
        }
      }, 10000);
    });

    it('should handle rapid join/leave operations without errors', (done) => {
      let operationsCompleted = 0;
      const totalOperations = 10;

      wsClient = io('http://localhost:3000/channels', {
        auth: {
          token: org1UserToken,
        },
      });

      wsClient.on('connect', () => {
        // Rapidly join and leave the channel
        for (let i = 0; i < 5; i++) {
          setTimeout(() => {
            wsClient.emit('joinChannel', { channelId: websocketChannelId });
          }, i * 100);
          
          setTimeout(() => {
            wsClient.emit('leaveChannel', { channelId: websocketChannelId });
          }, i * 100 + 50);
        }
      });

      wsClient.on('joinedChannel', () => {
        operationsCompleted++;
      });

      wsClient.on('leftChannel', () => {
        operationsCompleted++;
        
        if (operationsCompleted === totalOperations) {
          done();
        }
      });

      wsClient.on('error', (error: any) => {
        done(new Error(`WebSocket error: ${error.message || JSON.stringify(error)}`));
      });

      wsClient.on('connect_error', (error: any) => {
        done(new Error(`Connection failed: ${error.message}`));
      });

      // Timeout the test
      setTimeout(() => {
        if (operationsCompleted < totalOperations) {
          done(new Error(`Timeout: Only completed ${operationsCompleted}/${totalOperations} operations`));
        }
      }, 5000);
    });
  });
});