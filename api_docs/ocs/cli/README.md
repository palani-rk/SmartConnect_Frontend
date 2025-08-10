# SmartConnect CLI Tool

A command-line interface for managing SmartConnect API operations including authentication, users, channels, and user-channel assignments.

## Features

- **🎯 Interactive Menu System**: User-friendly menu navigation when no command is provided
- **🔐 Authentication**: Login, logout, and profile management
- **👥 User Management**: Create users and list users with pagination
- **📢 Channel Management**: Create channels and list channels with pagination
- **🔗 User-Channel Assignment**: Add users to channels, list channel members, and remove users from channels
- **💾 Persistent Configuration**: Stores authentication tokens securely
- **🚀 Direct Command Execution**: Support for both interactive and direct command modes

## Installation

1. Ensure Node.js is installed on your system
2. Navigate to the CLI directory:
   ```bash
   cd api_docs/ocs/cli
   ```

## Usage

### Make the script executable (Unix/Linux/macOS):
```bash
chmod +x smartconnect-cli.js
```

### 🎯 Interactive Mode (Recommended):
```bash
node smartconnect-cli.js
```
When no command is provided, the CLI starts in interactive mode with a user-friendly menu system featuring:
- 📋 Categorized command menus
- 🎨 Emoji-enhanced interface
- 🔄 Continuous operation until you choose to exit
- ❌ Graceful error handling
- 👋 Welcome messages and user status

### 🚀 Direct Command Execution:
```bash
node smartconnect-cli.js <command>
```

## Available Commands

### Authentication Commands

#### Login
```bash
node smartconnect-cli.js login
```
Interactive login with email and password. Stores authentication tokens locally.

#### Logout
```bash
node smartconnect-cli.js logout
```
Logout and clear stored authentication tokens.

#### Profile
```bash
node smartconnect-cli.js profile
```
Display current user profile information.

### User Management Commands

#### Create User
```bash
node smartconnect-cli.js create-user
```
Interactive user creation with fields:
- Email
- Password
- First Name
- Last Name
- Role (super_admin/org_admin/org_user/client)
- Organization ID (optional)

#### List Users
```bash
node smartconnect-cli.js list-users
```
List users with pagination options:
- Page number
- Limit per page
- Organization ID filter (optional)

### Channel Management Commands

#### Create Channel
```bash
node smartconnect-cli.js create-channel
```
Interactive channel creation with fields:
- Channel Name
- Description (optional)

#### List Channels
```bash
node smartconnect-cli.js list-channels
```
List channels with pagination options:
- Page number
- Limit per page

### User-Channel Assignment Commands

#### Add Users to Channel
```bash
node smartconnect-cli.js add-users-to-channel
```
Add multiple users to a channel:
- Channel ID
- User IDs (comma-separated)

#### List Channel Members
```bash
node smartconnect-cli.js list-channel-members
```
List all members of a specific channel:
- Channel ID

#### Remove User from Channel
```bash
node smartconnect-cli.js remove-user-from-channel
```
Remove a user from a channel:
- Channel ID
- User ID

### Utility Commands

#### Set API URL
```bash
node smartconnect-cli.js set-api-url
```
Configure the API base URL for requests.

#### Help
```bash
node smartconnect-cli.js help
node smartconnect-cli.js --help
node smartconnect-cli.js -h
```
Display help information and available commands.

## Configuration

The CLI stores configuration in `.smartconnect-config.json` in the same directory. This file contains:
- Access token
- Refresh token
- User information

**Note**: Keep this file secure and do not share it.

## API Endpoints Used

Based on the SmartConnect API specification:

- `POST /api/auth/login` - User authentication
- `POST /api/auth/logout` - User logout
- `GET /api/auth/me` - Get user profile
- `POST /api/users` - Create user
- `GET /api/users` - List users
- `POST /api/channels` - Create channel
- `GET /api/channels` - List channels
- `POST /api/channels/{id}/users` - Add users to channel
- `GET /api/channels/{id}/users` - List channel members
- `DELETE /api/channels/{id}/users/{userId}` - Remove user from channel

## Error Handling

The CLI provides clear error messages for:
- Authentication failures
- API request errors
- Invalid input validation
- Network connectivity issues

## Security Notes

- Passwords are masked during input
- Authentication tokens are stored locally
- All API requests use HTTPS
- Bearer token authentication for protected endpoints

## Interactive Menu Flow

When you run `node smartconnect-cli.js`, you'll see:

1. **Welcome Screen** - Shows current login status
2. **Main Menu** with categories:
   - 🔐 Authentication
   - 👥 User Management  
   - 📢 Channel Management
   - 🔗 User-Channel Assignment
   - 🔧 Utilities
3. **Sub-menus** with specific commands
4. **Execution** and option to continue or exit

## Examples

```bash
# Interactive mode (recommended for new users)
node smartconnect-cli.js

# Direct command execution
node smartconnect-cli.js login
node smartconnect-cli.js create-user
node smartconnect-cli.js list-channels
node smartconnect-cli.js add-users-to-channel
node smartconnect-cli.js profile
node smartconnect-cli.js logout
```