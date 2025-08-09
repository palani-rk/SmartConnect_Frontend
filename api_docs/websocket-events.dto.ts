import { IsString, IsNotEmpty, IsUUID } from 'class-validator';

/**
 * WebSocket Event Types
 */
export enum WebSocketEventType {
  NEW_MESSAGE = 'new_message',
  USER_JOINED = 'user_joined',
  USER_LEFT = 'user_left',
  CHANNEL_UPDATED = 'channel_updated',
}

/**
 * Base WebSocket Event DTO
 */
export abstract class BaseWebSocketEventDto {
  abstract eventType: WebSocketEventType;
  channelId!: string;
  timestamp!: Date;
}

/**
 * DTO for joining a channel room
 */
export class JoinChannelDto {
  @IsString()
  @IsNotEmpty()
  @IsUUID()
  channelId!: string;
}

/**
 * DTO for leaving a channel room
 */
export class LeaveChannelDto {
  @IsString()
  @IsNotEmpty()
  @IsUUID()
  channelId!: string;
}

/**
 * User information for WebSocket events
 */
export interface WebSocketUserDto {
  id: string;
  firstName: string;
  lastName: string;
  email: string;
}

/**
 * New message event payload
 */
export class NewMessageEventDto extends BaseWebSocketEventDto {
  override eventType = WebSocketEventType.NEW_MESSAGE;
  message: {
    id: string;
    channelId: string;
    userId: string;
    content: string;
    createdAt: Date;
    user: WebSocketUserDto;
  };

  constructor(messageData: NewMessageEventDto['message'], channelId: string) {
    super();
    this.channelId = channelId;
    this.message = messageData;
    this.timestamp = new Date();
  }
}

/**
 * User joined channel event payload
 */
export class UserJoinedEventDto extends BaseWebSocketEventDto {
  override eventType = WebSocketEventType.USER_JOINED;
  user: WebSocketUserDto;

  constructor(user: WebSocketUserDto, channelId: string) {
    super();
    this.channelId = channelId;
    this.user = user;
    this.timestamp = new Date();
  }
}

/**
 * User left channel event payload
 */
export class UserLeftEventDto extends BaseWebSocketEventDto {
  override eventType = WebSocketEventType.USER_LEFT;
  user: WebSocketUserDto;

  constructor(user: WebSocketUserDto, channelId: string) {
    super();
    this.channelId = channelId;
    this.user = user;
    this.timestamp = new Date();
  }
}

/**
 * Channel updated event payload
 */
export class ChannelUpdatedEventDto extends BaseWebSocketEventDto {
  override eventType = WebSocketEventType.CHANNEL_UPDATED;
  channel: {
    id: string;
    name: string;
    description: string | null;
    status: string;
    updatedAt: Date;
  };

  constructor(channelData: ChannelUpdatedEventDto['channel']) {
    super();
    this.channelId = channelData.id;
    this.channel = channelData;
    this.timestamp = new Date();
  }
}

/**
 * WebSocket error response
 */
export class WebSocketErrorDto {
  error: string;
  message: string;
  timestamp: Date;

  constructor(error: string, message: string) {
    this.error = error;
    this.message = message;
    this.timestamp = new Date();
  }
}

/**
 * WebSocket success response for room operations
 */
export class WebSocketSuccessDto {
  success: boolean;
  message: string;
  channelId?: string;
  timestamp: Date;

  constructor(message: string, channelId?: string) {
    this.success = true;
    this.message = message;
    if (channelId) {
      this.channelId = channelId;
    }
    this.timestamp = new Date();
  }
}