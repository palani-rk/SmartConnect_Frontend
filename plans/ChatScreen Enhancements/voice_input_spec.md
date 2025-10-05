
## User Story: Voice Recording Integration in MessageInput Widget

**As a** SmartConnect user  
**I want to** use voice recording within the existing message input area  
**So that I can** seamlessly switch between typing and speaking without leaving the familiar chat interface

### Acceptance Criteria

#### MessageInput Widget Enhancement
- **Given** I'm in the ChatScreen with the existing MessageInput widget visible
- **When** I see the message input area
- **Then** I should see:
  - Existing text input field
  - Send button (as currently implemented)
  - **NEW:** Microphone icon button next to the text input
  - **NEW:** Voice recording state indicators integrated into the same input area

#### Voice Recording States in MessageInput
- **Given** I tap the microphone button in MessageInput
- **When** recording starts
- **Then** the MessageInput should transform to show:
  - Text input field becomes disabled/hidden
  - Recording waveform visualization replaces the input field area
  - Recording timer displayed where character count usually shows
  - Stop recording button replaces the send button
  - Cancel button (X) appears next to stop button
  - Pulsing red border around the entire MessageInput widget

#### Language Selection Integration
- **Given** I long-press the microphone button in MessageInput
- **When** language selector appears
- **Then** it should:
  - Overlay above the MessageInput widget (not full screen)
  - Show 3-4 most common languages (English, Hindi, Tamil, Kannada)
  - Display current selected language with a checkmark (default is english)
  - Allow quick tap selection without disrupting chat view

#### Transcription Display in MessageInput
- **Given** I've finished recording
- **When** transcription completes
- **Then** the MessageInput should:
  - Show "Transcribing..." in the text input field with loading animation
  - Replace loading with transcribed text once complete
  - Re-enable text editing capabilities
  - Show microphone button again for additional recordings
  - Highlight uncertain words with subtle background color
  - Display confidence indicator as small text below input field

#### Error Handling Within MessageInput
- **Given** transcription fails
- **When** error occurs
- **Then** the MessageInput should:
  - Show error message in place of transcribed text
  - Provide "Retry" button where send button usually is
  - Offer "Keep Audio" option to attach recording without transcription
  - Allow user to switch back to normal text input
  - Maintain any previously typed text

#### Integration with Existing MessageInput Features
- **Given** I have transcribed text in the input field
- **When** I interact with the MessageInput
- **Then** I should be able to:
  - Edit transcribed text using existing text input functionality
  - Use existing send button behavior and loading states
  - Combine transcribed text with typed text
  - Access existing MessageInput features (character limits, validation)
  - See the same loading states when sending as current implementation


### Technical Integration Requirements

#### State Management with Existing Riverpod
- Voice recording state should integrate with existing MessageInput state
- Recording status should not interfere with message sending states
- Audio transcription should work with existing loading state management

#### UI Consistency
- Voice recording UI should match existing MessageInput styling
- Animation transitions should be smooth and consistent with current app feel
- Color scheme and typography should follow existing design system
- Recording states should respect existing dark/light theme settings

#### MessageList Integration
- **Given** audio transcription is in progress
- **When** new messages arrive in MessageList
- **Then** recording should continue uninterrupted
- **When** I send a transcribed message
- **Then** it should appear in MessageList using existing MessageBubble styling

### Definition of Done
- [ ] Voice recording integrates seamlessly with existing MessageInput widget
- [ ] All existing MessageInput functionality remains unchanged
- [ ] Recording states don't interfere with message sending/loading states
- [ ] Transcribed messages appear correctly in existing MessageBubble components
- [ ] State management works with current Riverpod implementation
- [ ] UI matches existing ChatScreen design patterns
- [ ] No breaking changes to existing messaging features
- [ ] Performance doesn't impact existing MessageList scroll behavior

### Priority: High
**Technical Scope:** Enhancement to existing MessageInput widget rather than new component creation
**Integration Points:** MessageInput state management, existing send functionality, MessageBubble display

This approach ensures the voice recording feature feels native to your existing chat experience rather than bolted on. Would you like me to detail the specific state transitions for the MessageInput widget or break down the Riverpod state management changes needed?;;