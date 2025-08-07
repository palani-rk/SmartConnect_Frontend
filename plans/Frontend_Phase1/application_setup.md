# Frontend Architecture Specification for Multi-Tenant SaaS Collaboration Platform (TypeScript)

## Project Overview

This document outlines the frontend architecture for a multi-tenant SaaS collaboration platform with the following core modules:
- Organization and User Management
- Channel Management (within organization boundaries)
- Message Management (real-time messaging with WebSocket support)

**Language**: **TypeScript** for enhanced type safety, better developer experience, and improved code maintainability.

## Architecture Approach

### 1. Hybrid Web-Native Strategy

The application will use a **hybrid architecture** combining Progressive Web App (PWA) capabilities with selective native components. This approach allows:

- **Web Views**: Channel management, user settings, organization management
- **Native Components**: Real-time messaging, push notifications, camera access
- **Shared Codebase**: Maximum code reuse between web and mobile platforms
- **Type Safety**: Full TypeScript support across all platforms

### 2. Cross-Platform Framework Selection

**Primary Framework**: React Native with React Native Web + TypeScript
- **React Native**: Core mobile application development
- **React Native Web**: Web platform support using the same codebase
- **Expo**: Development tooling and deployment platform
- **TypeScript**: Static type checking and enhanced developer experience

## Technology Stack

### Core Frameworks & Libraries

#### 1. **TypeScript & Development Tools**
```json
{
  "typescript": "^5.3.0",
  "@types/react": "^18.2.0",
  "@types/react-native": "^0.73.0",
  "metro-react-native-babel-preset": "^0.77.0",
  "@typescript-eslint/eslint-plugin": "^6.12.0",
  "@typescript-eslint/parser": "^6.12.0"
}
```

#### 2. **UI Framework & Component Library**
```json
{
  "react-native": "^0.73.0",
  "react-native-web": "^0.19.0",
  "expo": "~50.0.0",
  "react-native-paper": "^5.11.0",
  "react-native-vector-icons": "^10.0.0",
  "react-native-safe-area-context": "^4.8.0",
  "@types/react-native-vector-icons": "^6.4.18"
}
```

#### 3. **State Management (Simplified)**
```json
{
  "zustand": "^4.4.7"
}
```

#### 4. **Navigation & Routing**
```json
{
  "@react-navigation/native": "^6.1.9",
  "@react-navigation/stack": "^6.3.20",
  "@react-navigation/bottom-tabs": "^6.5.11",
  "@react-navigation/drawer": "^6.6.6",
  "react-router-dom": "^6.8.0"
}
```

#### 5. **Other Core Dependencies**
```json
{
  "react-native-webview": "^13.6.4",
  "socket.io-client": "^4.7.4",
  "@react-native-async-storage/async-storage": "^1.21.0",
  "react-hook-form": "^7.48.2",
  "yup": "^1.4.0",
  "@hookform/resolvers": "^3.3.2",
  "axios": "^1.6.2",
  "@tanstack/react-query": "^5.8.4",
  "@types/yup": "^0.32.0"
}
```

## Folder Structure (TypeScript)

```
src/
├── types/                         # Global TypeScript definitions
│   ├── api.ts                     # API response types
│   ├── user.ts                    # User-related types
│   ├── organization.ts            # Organization types
│   ├── channel.ts                 # Channel types
│   ├── message.ts                 # Message types
│   ├── theme.ts                   # Theme types
│   └── navigation.ts              # Navigation param types
├── core/                          # Core utilities and configurations
│   ├── api/
│   │   ├── client.ts              # Axios client with types
│   │   ├── endpoints.ts           # API endpoints
│   │   └── interceptors.ts        # Request/response interceptors
│   ├── config/
│   │   ├── environment.ts         # Environment configuration
│   │   ├── constants.ts           # App constants
│   │   └── theme.ts               # Theme configuration
│   └── utils/
│       ├── storage.ts             # Storage utilities
│       ├── validation.ts          # Validation schemas
│       └── helpers.ts             # Helper functions
├── stores/                        # Zustand stores (TypeScript)
│   ├── authStore.ts               # Authentication state
│   ├── messageStore.ts            # Real-time messaging state
│   ├── themeStore.ts              # Theme and tenant customization
│   └── organizationStore.ts       # Organization and channel data
├── features/                      # Feature-based modules
│   ├── auth/
│   │   ├── components/
│   │   │   ├── LoginForm.tsx
│   │   │   └── SignupForm.tsx
│   │   ├── hooks/
│   │   │   └── useAuth.ts
│   │   ├── screens/
│   │   │   ├── LoginScreen.tsx
│   │   │   └── SignupScreen.tsx
│   │   ├── services/
│   │   │   └── authService.ts
│   │   └── types/
│   │       └── auth.ts
│   ├── organizations/
│   │   ├── components/
│   │   │   ├── OrgCard.tsx
│   │   │   └── OrgWebView.tsx
│   │   ├── screens/
│   │   │   └── OrganizationScreen.tsx
│   │   ├── hooks/
│   │   │   └── useOrganization.ts
│   │   └── types/
│   │       └── organization.ts
│   ├── channels/
│   │   ├── components/
│   │   │   ├── ChannelList.tsx
│   │   │   └── ChannelWebView.tsx
│   │   ├── screens/
│   │   │   └── ChannelsScreen.tsx
│   │   ├── hooks/
│   │   │   └── useChannels.ts
│   │   └── types/
│   │       └── channel.ts
│   └── messaging/
│       ├── components/
│       │   ├── MessageBubble.tsx
│       │   ├── MessageInput.tsx
│       │   └── ChatHeader.tsx
│       ├── hooks/
│       │   ├── useWebSocket.ts
│       │   └── useMessages.ts
│       ├── screens/
│       │   └── ChatScreen.tsx
│       └── types/
│           └── message.ts
├── shared/
│   ├── components/
│   │   ├── atoms/
│   │   │   ├── Button.tsx
│   │   │   ├── Input.tsx
│   │   │   ├── Text.tsx
│   │   │   └── Avatar.tsx
│   │   ├── molecules/
│   │   │   ├── SearchBar.tsx
│   │   │   ├── UserAvatar.tsx
│   │   │   └── ListItem.tsx
│   │   └── organisms/
│   │       ├── Header.tsx
│   │       ├── NavigationDrawer.tsx
│   │       └── BottomSheet.tsx
│   ├── hooks/
│   │   ├── useDebounce.ts
│   │   ├── useLocalStorage.ts
│   │   ├── useTheme.ts
│   │   ├── useAuth.ts
│   │   └── useNetworkStatus.ts
│   └── services/
│       ├── notificationService.ts
│       └── storageService.ts
├── navigation/
│   ├── AppNavigator.tsx
│   ├── AuthNavigator.tsx
│   ├── MainTabNavigator.tsx
│   └── WebNavigator.tsx
├── theme/
│   ├── paperTheme.ts
│   ├── tenantThemes.ts
│   └── constants.ts
└── assets/
    ├── images/
    ├── fonts/
    ├── icons/
    └── animations/
```

## TypeScript Configuration

### **TypeScript Config**
```json
// tsconfig.json
{
  "extends": "expo/tsconfig.base",
  "compilerOptions": {
    "target": "ES2020",
    "lib": ["ES2020"],
    "allowJs": true,
    "skipLibCheck": true,
    "esModuleInterop": true,
    "allowSyntheticDefaultImports": true,
    "strict": true,
    "forceConsistentCasingInFileNames": true,
    "noFallthroughCasesInSwitch": true,
    "module": "esnext",
    "moduleResolution": "node",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "noEmit": true,
    "jsx": "react-jsx",
    "baseUrl": ".",
    "paths": {
      "@/*": ["src/*"],
      "@/types/*": ["src/types/*"],
      "@/stores/*": ["src/stores/*"],
      "@/components/*": ["src/shared/components/*"],
      "@/hooks/*": ["src/shared/hooks/*"],
      "@/theme/*": ["src/theme/*"],
      "@/utils/*": ["src/core/utils/*"]
    }
  },
  "include": [
    "src/**/*",
    "App.tsx"
  ],
  "exclude": [
    "node_modules"
  ]
}
```


Here are the CLI commands to set up your initial React Native TypeScript application with Expo:

## Initial Project Setup

### **1. Create New Expo App with TypeScript**
```bash
# Create new project with TypeScript template
npx create-expo-app@latest SmartConnect_Frontend --template default

# Navigate to project directory
cd SmartConnect_Frontend
```

The `default` template includes TypeScript configuration, Expo Router, and basic navigation structure by default.[1][2]

### **2. Install Core Dependencies**
```bash
# Install UI components (React Native Paper)
npx expo install react-native-paper react-native-vector-icons react-native-safe-area-context

# Install state management
npm install zustand

# Install navigation
npx expo install @react-navigation/native @react-navigation/stack @react-navigation/bottom-tabs @react-navigation/drawer

# Install form handling and validation
npm install react-hook-form yup @hookform/resolvers

# Install API and real-time communication
npm install axios @tanstack/react-query socket.io-client

# Install WebView support
npx expo install react-native-webview

# Install storage
npx expo install @react-native-async-storage/async-storage
```

### **3. Install TypeScript Development Dependencies**
```bash
# TypeScript types (if not already installed)
npx expo install typescript @types/react @types/react-native --dev

# Additional types for libraries
npm install --save-dev @types/yup @types/react-native-vector-icons
```

### **4. Configure TypeScript**
```bash
# Generate TypeScript configuration
npx expo customize tsconfig.json
```

### **5. Set Up Development Environment**
```bash
# Start development server
npx expo start

# Alternative commands:
# For web development
npx expo start --web

# For iOS simulator
npx expo start --ios

# For Android emulator
npx expo start --android
```

## Project Structure Setup Commands

### **6. Create Folder Structure**
```bash
# Create main directories
mkdir -p src/{types,stores,features,shared,navigation,theme,core}

# Create feature directories
mkdir -p src/features/{auth,organizations,channels,messaging}
mkdir -p src/features/auth/{components,hooks,screens,services,types}
mkdir -p src/features/messaging/{components,hooks,screens,types}

# Create shared directories
mkdir -p src/shared/{components,hooks,services}
mkdir -p src/shared/components/{atoms,molecules,organisms}

# Create core directories  
mkdir -p src/core/{api,config,utils}

# Create theme directories
mkdir -p src/theme
```

## Configuration Files

### **7. Update Package.json Scripts**
Add these scripts to your `package.json`:
```json
{
  "scripts": {
    "start": "expo start",
    "android": "expo start --android",
    "ios": "expo start --ios", 
    "web": "expo start --web",
    "build:web": "expo export --platform web",
    "build:android": "eas build --platform android",
    "build:ios": "eas build --platform ios",
    "type-check": "tsc --noEmit"
  }
}
```

### **8. Set Up Path Aliases (Optional but Recommended)**
The TypeScript configuration should already include path aliases from our architecture spec:
```typescript
// tsconfig.json (auto-generated, then customize)
{
  "extends": "expo/tsconfig.base",
  "compilerOptions": {
    "strict": true,
    "baseUrl": ".",
    "paths": {
      "@/*": ["src/*"],
      "@/types/*": ["src/types/*"],
      "@/stores/*": ["src/stores/*"],
      "@/components/*": ["src/shared/components/*"],
      "@/hooks/*": ["src/shared/hooks/*"],
      "@/theme/*": ["src/theme/*"],
      "@/utils/*": ["src/core/utils/*"]
    }
  }
}
```

## Development Commands

### **9. Essential Development Commands**
```bash
# Type checking
npx tsc --noEmit

# Start with specific platform
npx expo start --ios     # iOS simulator
npx expo start --android # Android emulator  
npx expo start --web     # Web browser

# Install additional packages (use expo install for React Native packages)
npx expo install package-name

# Clear cache if needed
npx expo start --clear
```

### **10. Build and Deploy Commands**
```bash
# For EAS Build (when ready for production)
npm install -g @expo/eos-cli
eas login
eas build:configure
eas build --platform ios
eas build --platform android

# For web deployment
npx expo export --platform web
```

## Quick Start Verification

### **11. Test the Setup**
```bash
# Check if everything is working
npx expo start

# In a new terminal, run type checking
npx tsc --noEmit
```

## Additional Setup Commands (When Ready)

### **12. PWA Configuration (Later)**
```bash
# Install PWA dependencies
npm install workbox-webpack-plugin workbox-runtime workbox-strategies
```

### **13. Push Notifications Setup (Later)**
```bash
# Install notification dependencies
npx expo install expo-notifications @react-native-firebase/messaging
```

## Key Commands Summary

| Command | Purpose |
|---------|---------|
| `npx create-expo-app@latest --template default` | Create new TypeScript project |
| `npx expo start` | Start development server |
| `npx expo install package-name` | Install React Native compatible packages |
| `npm install package-name` | Install regular npm packages |
| `npx tsc --noEmit` | Type check without building |
| `npx expo customize tsconfig.json` | Generate TypeScript config |

The `npx create-expo-app` command with the default template gives you TypeScript support out of the box, and using `npx expo install` ensures package compatibility with your React Native version.[3][4][1]

After running these commands, you'll have a fully configured React Native TypeScript application that matches the architecture specification we discussed, ready for building your multi-tenant SaaS collaboration platform.

[1] https://docs.expo.dev/tutorial/create-your-first-app/
[2] https://docs.expo.dev/more/create-expo
[3] https://docs.expo.dev/more/expo-cli/
[4] https://docs.expo.dev/guides/typescript/
[5] https://reactnative.dev/docs/0.70/environment-setup
[6] https://reactnative.dev/docs/getting-started-without-a-framework
[7] https://www.dhiwise.com/post/easy-steps-to-install-expo-cli-npm-for-your-development
[8] https://reactnative.dev/docs/environment-setup
[9] https://www.youtube.com/watch?v=m1-bc53EGh8
[10] https://reactnative.dev/docs/typescript
[11] https://www.youtube.com/watch?v=j4-XVa8kuts
[12] https://react.dev/learn/creating-a-react-app
[13] https://www.youtube.com/watch?v=Xb-HxFGayfY
[14] https://reactnative.dev/docs/set-up-your-environment
[15] https://www.headway.io/blog/react-native-quick-start-expo-eslint-typescript-and-prettier
