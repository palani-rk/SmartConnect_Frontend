#!/usr/bin/env node

const https = require('https');
const http = require('http');
const fs = require('fs');
const path = require('path');
const readline = require('readline');

// Socket.IO client (optional dependency)
let io;
try {
    io = require('socket.io-client');
} catch (error) {
    console.log('⚠️ socket.io-client not installed. WebSocket features disabled.');
    console.log('   Run: npm install socket.io-client');
}

class SmartConnectCLI {
    constructor() {
        this.baseUrl = 'http://localhost:3000';  
        this.configFile = path.join(__dirname, '.smartconnect-config.json');
        this.config = this.loadConfig();
        this.socket = null;
        this.isWebSocketConnected = false;
    }

    loadConfig() {
        try {
            if (fs.existsSync(this.configFile)) {
                return JSON.parse(fs.readFileSync(this.configFile, 'utf8'));
            }
        } catch (error) {
            console.error('Error loading config:', error.message);
        }
        return { token: null, refreshToken: null, user: null };
    }

    saveConfig() {
        try {
            fs.writeFileSync(this.configFile, JSON.stringify(this.config, null, 2));
        } catch (error) {
            console.error('Error saving config:', error.message);
        }
    }

    async makeRequest(method, endpoint, data = null, requiresAuth = true) {
        return new Promise((resolve, reject) => {
            const url = new URL(endpoint, this.baseUrl);
            
            const options = {
                method,
                headers: {
                    'Content-Type': 'application/json',
                    'User-Agent': 'SmartConnect-CLI/1.0'
                }
            };

            if (requiresAuth && this.config.token) {
                options.headers['Authorization'] = `Bearer ${this.config.token}`;
            }

            // Choose HTTP or HTTPS module based on protocol
            const requestModule = url.protocol === 'https:' ? https : http;
            const req = requestModule.request(url, options, (res) => {
                let body = '';
                res.on('data', chunk => body += chunk);
                res.on('end', () => {
                    try {
                        const response = body ? JSON.parse(body) : {};
                        if (res.statusCode >= 200 && res.statusCode < 300) {
                            resolve(response);
                        } else {
                            reject(new Error(`HTTP ${res.statusCode}: ${response.message || body}`));
                        }
                    } catch (error) {
                        reject(new Error(`Invalid JSON response: ${body}`));
                    }
                });
            });

            req.on('error', reject);

            if (data) {
                req.write(JSON.stringify(data));
            }

            req.end();
        });
    }

    async prompt(question) {
        const rl = readline.createInterface({
            input: process.stdin,
            output: process.stdout
        });

        return new Promise(resolve => {
            rl.question(question, answer => {
                rl.close();
                resolve(answer.trim());
            });
        });
    }

    async selectFromMenu(title, options) {
        console.log(`\n=== ${title} ===`);
        options.forEach((option, index) => {
            console.log(`${index + 1}. ${option.label}`);
        });
        console.log('0. Exit');

        while (true) {
            const choice = await this.prompt('\nSelect an option: ');
            const index = parseInt(choice) - 1;

            if (choice === '0') {
                console.log('Goodbye!');
                process.exit(0);
            }

            if (index >= 0 && index < options.length) {
                return options[index].value;
            }

            console.log('Invalid selection. Please try again.');
        }
    }

    async promptPassword(question) {
        const rl = readline.createInterface({
            input: process.stdin,
            output: process.stdout
        });

        return new Promise(resolve => {
            rl.question(question, answer => {
                rl.close();
                resolve(answer.trim());
            });
            rl._writeToOutput = () => {
                rl.output.write('*');
            };
        });
    }

    // Authentication Commands
    async login() {
        try {
            console.log('=== SmartConnect Login ===');
            const email = await this.prompt('Email: ');
            const password = await this.promptPassword('Password: ');

            const response = await this.makeRequest('POST', '/api/auth/login', {
                email,
                password
            }, false);

            this.config.token = response.accessToken;
            this.config.refreshToken = response.refreshToken;
            this.config.user = response.user;
            this.saveConfig();

            console.log('✓ Login successful!');
            console.log(`Welcome, ${response.user.firstName} ${response.user.lastName} (${response.user.role})`);
        } catch (error) {
            console.error('✗ Login failed:', error.message);
        }
    }

    async logout() {
        try {
            if (this.config.token) {
                await this.makeRequest('POST', '/api/auth/logout');
            }
            this.config = { token: null, refreshToken: null, user: null };
            this.saveConfig();
            console.log('✓ Logged out successfully');
        } catch (error) {
            console.error('✗ Logout error:', error.message);
        }
    }

    async profile() {
        try {
            const profile = await this.makeRequest('GET', '/api/auth/me');
            console.log('=== User Profile ===');
            console.log(`ID: ${profile.id}`);
            console.log(`Name: ${profile.fullName}`);
            console.log(`Email: ${profile.email}`);
            console.log(`Role: ${profile.role}`);
            console.log(`Organization: ${profile.organizationId || 'None'}`);
            console.log(`Created: ${new Date(profile.createdAt).toLocaleDateString()}`);
        } catch (error) {
            console.error('✗ Failed to get profile:', error.message);
        }
    }

    // User Management Commands
    async createUser() {
        try {
            console.log('=== Create User ===');
            const email = await this.prompt('Email: ');
            const password = await this.promptPassword('Password: ');
            const firstName = await this.prompt('First Name: ');
            const lastName = await this.prompt('Last Name: ');
            const role = await this.prompt('Role (super_admin/org_admin/org_user/client): ');
            const organizationId = await this.prompt('Organization ID (optional): ');

            const userData = {
                email,
                password,
                firstName,
                lastName,
                role
            };

            if (organizationId) {
                userData.organizationId = organizationId;
            }

            const user = await this.makeRequest('POST', '/api/users', userData);
            console.log('✓ User created successfully!');
            console.log(`ID: ${user.id}`);
            console.log(`Name: ${user.fullName}`);
            console.log(`Email: ${user.email}`);
            console.log(`Role: ${user.role}`);
        } catch (error) {
            console.error('✗ Failed to create user:', error.message);
        }
    }

    async listUsers() {
        try {
            const page = await this.prompt('Page (default: 1): ') || '1';
            const limit = await this.prompt('Limit (default: 10): ') || '10';
            const organizationId = await this.prompt('Organization ID (optional): ');

            let endpoint = `/api/users?page=${page}&limit=${limit}`;
            if (organizationId) {
                endpoint += `&organizationId=${organizationId}`;
            }

            const response = await this.makeRequest('GET', endpoint);
            console.log(`=== Users (Page ${response.page}/${response.totalPages}) ===`);
            response.data.forEach(user => {
                console.log(`${user.id} | ${user.fullName} | ${user.email} | ${user.role} | ${user.status}`);
            });
            console.log(`Total: ${response.total} users`);
        } catch (error) {
            console.error('✗ Failed to list users:', error.message);
        }
    }

    // Channel Management Commands
    async createChannel() {
        try {
            console.log('=== Create Channel ===');
            const name = await this.prompt('Channel Name: ');
            const description = await this.prompt('Description (optional): ');

            const channelData = { name };
            if (description) {
                channelData.description = description;
            }

            const channel = await this.makeRequest('POST', '/api/channels', channelData);
            console.log('✓ Channel created successfully!');
            console.log(`ID: ${channel.id}`);
            console.log(`Name: ${channel.name}`);
            console.log(`Description: ${channel.description || 'None'}`);
            console.log(`Status: ${channel.status}`);
        } catch (error) {
            console.error('✗ Failed to create channel:', error.message);
        }
    }

    async listChannels() {
        try {
            const page = await this.prompt('Page (default: 1): ') || '1';
            const limit = await this.prompt('Limit (default: 10): ') || '10';

            const response = await this.makeRequest('GET', `/api/channels?page=${page}&limit=${limit}`);
            console.log(`=== Channels (Page ${response.page}/${response.totalPages}) ===`);
            response.data.forEach(channel => {
                console.log(`${channel.id} | ${channel.name} | ${channel.status} | ${channel.description || 'No description'}`);
            });
            console.log(`Total: ${response.total} channels`);
        } catch (error) {
            console.error('✗ Failed to list channels:', error.message);
        }
    }

    // User-Channel Assignment Commands
    async addUsersToChannel() {
        try {
            console.log('=== Add Users to Channel ===');
            const channelId = await this.prompt('Channel ID: ');
            const userIds = await this.prompt('User IDs (comma-separated): ');

            const userIdArray = userIds.split(',').map(id => id.trim()).filter(id => id);

            await this.makeRequest('POST', `/api/channels/${channelId}/users`, {
                userIds: userIdArray
            });

            console.log('✓ Users added to channel successfully!');
        } catch (error) {
            console.error('✗ Failed to add users to channel:', error.message);
        }
    }

    async listChannelMembers() {
        try {
            console.log('=== Channel Members ===');
            const channelId = await this.prompt('Channel ID: ');

            const members = await this.makeRequest('GET', `/api/channels/${channelId}/users`);
            console.log(`=== Members of Channel ${channelId} ===`);
            members.forEach(member => {
                console.log(`${member.user.id} | ${member.user.firstName} ${member.user.lastName} | ${member.user.email} | ${member.role} | Joined: ${new Date(member.joinedAt).toLocaleDateString()}`);
            });
        } catch (error) {
            console.error('✗ Failed to list channel members:', error.message);
        }
    }

    async removeUserFromChannel() {
        try {
            console.log('=== Remove User from Channel ===');
            const channelId = await this.prompt('Channel ID: ');
            const userId = await this.prompt('User ID: ');

            await this.makeRequest('DELETE', `/api/channels/${channelId}/users/${userId}`);
            console.log('✓ User removed from channel successfully!');
        } catch (error) {
            console.error('✗ Failed to remove user from channel:', error.message);
        }
    }

    // WebSocket Commands
    async connectWebSocket() {
        if (!io) {
            console.error('❌ socket.io-client not installed. Run: npm install socket.io-client');
            return;
        }

        if (!this.config.token) {
            console.error('❌ Please login first to connect to WebSocket');
            return;
        }

        try {
            console.log('🔌 Connecting to WebSocket...');
            const websocketUrl = `${this.baseUrl}/channels`;
            
            this.socket = io(websocketUrl, {
                auth: {
                    token: this.config.token
                },
                transports: ['websocket']
            });

            this.setupWebSocketHandlers();

            // Wait for connection
            await new Promise((resolve, reject) => {
                const timeout = setTimeout(() => {
                    reject(new Error('Connection timeout'));
                }, 10000);

                this.socket.on('connect', () => {
                    clearTimeout(timeout);
                    this.isWebSocketConnected = true;
                    console.log('✅ WebSocket connected successfully!');
                    console.log(`   Socket ID: ${this.socket.id}`);
                    resolve();
                });

                this.socket.on('connect_error', (error) => {
                    clearTimeout(timeout);
                    reject(error);
                });
            });

        } catch (error) {
            console.error('❌ WebSocket connection failed:', error.message);
            this.isWebSocketConnected = false;
        }
    }

    setupWebSocketHandlers() {
        if (!this.socket) return;

        this.socket.on('disconnect', () => {
            console.log('🔌 WebSocket disconnected');
            this.isWebSocketConnected = false;
        });

        this.socket.on('connect_error', (error) => {
            console.error('❌ WebSocket connection error:', error);
            this.isWebSocketConnected = false;
        });

        this.socket.on('new_message', (data) => {
            console.log('\n📨 New Message Received:');
            console.log(`   Channel: ${data.channelId}`);
            console.log(`   From: ${data.message.user.firstName} ${data.message.user.lastName}`);
            console.log(`   Content: ${data.message.content}`);
            console.log(`   Time: ${new Date(data.message.createdAt).toLocaleString()}`);
        });

        this.socket.on('user_joined', (data) => {
            console.log(`\n👋 User joined channel ${data.channelId}: ${JSON.stringify(data.user)}`);
        });

        this.socket.on('user_left', (data) => {
            console.log(`\n👋 User left channel ${data.channelId}: ${JSON.stringify(data.user)}`);
        });

        this.socket.on('error', (data) => {
            console.error('\n❌ WebSocket error:', data);
        });

        this.socket.on('success', (data) => {
            console.log('\n✅ WebSocket success:', data);
        });
    }

    async disconnectWebSocket() {
        if (this.socket) {
            this.socket.disconnect();
            this.socket = null;
            this.isWebSocketConnected = false;
            console.log('✓ WebSocket disconnected');
        } else {
            console.log('⚠️ WebSocket is not connected');
        }
    }

    async joinChannel() {
        if (!this.isWebSocketConnected) {
            console.error('❌ WebSocket is not connected. Connect first.');
            return;
        }

        try {
            const channelId = await this.prompt('Channel ID to join: ');
            console.log(`📢 Joining channel: ${channelId}`);
            
            this.socket.emit('join_channel', { channelId });
            console.log('✅ Join channel request sent');
            console.log('   You will now receive real-time messages from this channel');
            
        } catch (error) {
            console.error('❌ Failed to join channel:', error.message);
        }
    }

    async leaveChannel() {
        if (!this.isWebSocketConnected) {
            console.error('❌ WebSocket is not connected');
            return;
        }

        try {
            const channelId = await this.prompt('Channel ID to leave: ');
            console.log(`📢 Leaving channel: ${channelId}`);
            
            this.socket.emit('leave_channel', { channelId });
            console.log('✅ Leave channel request sent');
            
        } catch (error) {
            console.error('❌ Failed to leave channel:', error.message);
        }
    }

    async sendTestMessage() {
        if (!this.isWebSocketConnected) {
            console.error('❌ WebSocket is not connected');
            return;
        }

        try {
            const channelId = await this.prompt('Channel ID: ');
            const content = await this.prompt('Message content: ');
            
            console.log(`📤 Sending test message to channel: ${channelId}`);
            this.socket.emit('send_message', {
                channelId,
                content
            });
            console.log('✅ Test message sent via WebSocket');
            
        } catch (error) {
            console.error('❌ Failed to send test message:', error.message);
        }
    }

    async monitorChannel() {
        if (!this.isWebSocketConnected) {
            console.error('❌ WebSocket is not connected. Connect first.');
            return;
        }

        try {
            const channelId = await this.prompt('Channel ID to monitor: ');
            console.log(`👁️ Monitoring channel: ${channelId}`);
            console.log('   Press Ctrl+C to stop monitoring');
            
            // Join the channel
            this.socket.emit('join_channel', { channelId });
            
            // Keep the process running to listen for messages
            console.log('\n🎧 Listening for real-time messages...\n');
            
            // Handle Ctrl+C gracefully
            process.on('SIGINT', () => {
                console.log('\n\n⏹️ Stopping monitor...');
                this.socket.emit('leave_channel', { channelId });
                console.log('✓ Left channel and stopped monitoring');
                process.exit(0);
            });
            
            // Keep alive
            await new Promise(() => {}); // This will run indefinitely until Ctrl+C
            
        } catch (error) {
            console.error('❌ Failed to monitor channel:', error.message);
        }
    }

    getWebSocketStatus() {
        if (this.isWebSocketConnected) {
            console.log('🟢 WebSocket Status: Connected');
            console.log(`   Socket ID: ${this.socket?.id}`);
        } else {
            console.log('🔴 WebSocket Status: Disconnected');
        }
    }

    // Utility Commands
    async setApiUrl() {
        const newUrl = await this.prompt('Enter API URL: ');
        this.baseUrl = newUrl;
        console.log(`✓ API URL set to: ${newUrl}`);
    }

    showWelcome() {
        console.log(`\n🚀 SmartConnect CLI Tool`);
        console.log('=======================');
        if (this.config.user) {
            console.log(`Welcome back, ${this.config.user.firstName} ${this.config.user.lastName} (${this.config.user.role})`);
        } else {
            console.log('Please login to get started');
        }
    }

    getMenuOptions() {
        const authOptions = [
            { label: '🔐 Login', value: 'login' },
            { label: '👤 View Profile', value: 'profile' },
            { label: '🚪 Logout', value: 'logout' }
        ];

        const userOptions = [
            { label: '👥 Create User', value: 'create-user' },
            { label: '📋 List Users', value: 'list-users' }
        ];

        const channelOptions = [
            { label: '📢 Create Channel', value: 'create-channel' },
            { label: '📜 List Channels', value: 'list-channels' }
        ];

        const assignmentOptions = [
            { label: '➕ Add Users to Channel', value: 'add-users-to-channel' },
            { label: '👫 List Channel Members', value: 'list-channel-members' },
            { label: '➖ Remove User from Channel', value: 'remove-user-from-channel' }
        ];

        const websocketOptions = [
            { label: '🔌 Connect WebSocket', value: 'connect-websocket' },
            { label: '🔌 Disconnect WebSocket', value: 'disconnect-websocket' },
            { label: '📢 Join Channel', value: 'join-channel' },
            { label: '📢 Leave Channel', value: 'leave-channel' },
            { label: '📤 Send Test Message', value: 'send-test-message' },
            { label: '👁️ Monitor Channel', value: 'monitor-channel' },
            { label: '📊 WebSocket Status', value: 'websocket-status' }
        ];

        const utilityOptions = [
            { label: '🔧 Set API URL', value: 'set-api-url' },
            { label: '❓ Help', value: 'help' }
        ];

        return {
            auth: authOptions,
            user: userOptions,
            channel: channelOptions,
            assignment: assignmentOptions,
            websocket: websocketOptions,
            utility: utilityOptions
        };
    }

    async runInteractiveMode() {
        this.showWelcome();
        
        while (true) {
            try {
                const category = await this.selectFromMenu('Main Menu', [
                    { label: '🔐 Authentication', value: 'auth' },
                    { label: '👥 User Management', value: 'user' },
                    { label: '📢 Channel Management', value: 'channel' },
                    { label: '🔗 User-Channel Assignment', value: 'assignment' },
                    { label: '🌐 WebSocket Testing', value: 'websocket' },
                    { label: '🔧 Utilities', value: 'utility' }
                ]);

                const options = this.getMenuOptions();
                const command = await this.selectFromMenu(
                    category.charAt(0).toUpperCase() + category.slice(1) + ' Commands',
                    options[category]
                );

                await this.executeCommand(command);
                
                const continueChoice = await this.prompt('\nPress Enter to continue or type "exit" to quit: ');
                if (continueChoice.toLowerCase() === 'exit') {
                    console.log('Goodbye!');
                    break;
                }
            } catch (error) {
                console.error('Error:', error.message);
                const continueChoice = await this.prompt('\nPress Enter to continue or type "exit" to quit: ');
                if (continueChoice.toLowerCase() === 'exit') {
                    break;
                }
            }
        }
    }

    showHelp() {
        console.log(`\n🚀 SmartConnect CLI Tool\n=======================\n\nAuthentication Commands:\n  login                    - Login with email/password\n  logout                   - Logout and clear stored tokens\n  profile                  - Show current user profile\n\nUser Management Commands:\n  create-user             - Create a new user\n  list-users              - List users with pagination\n\nChannel Management Commands:\n  create-channel          - Create a new channel\n  list-channels           - List channels with pagination\n\nUser-Channel Assignment Commands:\n  add-users-to-channel    - Add users to a channel\n  list-channel-members    - List members of a channel\n  remove-user-from-channel - Remove a user from a channel\n\nWebSocket Testing Commands:\n  connect-websocket       - Connect to WebSocket server\n  disconnect-websocket    - Disconnect from WebSocket server\n  join-channel           - Join a channel via WebSocket\n  leave-channel          - Leave a channel via WebSocket\n  send-test-message      - Send a test message via WebSocket\n  monitor-channel        - Monitor a channel for real-time messages\n  websocket-status       - Show WebSocket connection status\n\nUtility Commands:\n  set-api-url             - Set the API base URL\n  help                    - Show this help message\n\nExamples:\n  node smartconnect-cli.js login\n  node smartconnect-cli.js connect-websocket\n  node smartconnect-cli.js monitor-channel\n  node smartconnect-cli.js              # Interactive mode\n\nWebSocket Testing Workflow:\n  1. node smartconnect-cli.js login\n  2. node smartconnect-cli.js connect-websocket\n  3. node smartconnect-cli.js monitor-channel\n  4. Send messages from Flutter app to see real-time updates`);
    }

    async executeCommand(command) {
        switch (command.toLowerCase()) {
            case 'login':
                await this.login();
                break;
            case 'logout':
                await this.logout();
                break;
            case 'profile':
                await this.profile();
                break;
            case 'create-user':
                await this.createUser();
                break;
            case 'list-users':
                await this.listUsers();
                break;
            case 'create-channel':
                await this.createChannel();
                break;
            case 'list-channels':
                await this.listChannels();
                break;
            case 'add-users-to-channel':
                await this.addUsersToChannel();
                break;
            case 'list-channel-members':
                await this.listChannelMembers();
                break;
            case 'remove-user-from-channel':
                await this.removeUserFromChannel();
                break;
            case 'connect-websocket':
                await this.connectWebSocket();
                break;
            case 'disconnect-websocket':
                await this.disconnectWebSocket();
                break;
            case 'join-channel':
                await this.joinChannel();
                break;
            case 'leave-channel':
                await this.leaveChannel();
                break;
            case 'send-test-message':
                await this.sendTestMessage();
                break;
            case 'monitor-channel':
                await this.monitorChannel();
                break;
            case 'websocket-status':
                this.getWebSocketStatus();
                break;
            case 'set-api-url':
                await this.setApiUrl();
                break;
            case 'help':
            case '--help':
            case '-h':
                this.showHelp();
                break;
            default:
                console.error(`Unknown command: ${command}`);
                this.showHelp();
        }
    }

    async run() {
        const command = process.argv[2];

        if (!command) {
            // Interactive mode
            await this.runInteractiveMode();
            return;
        }

        // Direct command execution
        await this.executeCommand(command);
    }
}

// Run the CLI
if (require.main === module) {
    const cli = new SmartConnectCLI();
    cli.run().catch(error => {
        console.error('CLI Error:', error.message);
        process.exit(1);
    });
}

module.exports = SmartConnectCLI;