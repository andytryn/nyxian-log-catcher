# Log Catcher - iOS Console Log Management App

A native iOS application that provides a comprehensive console log management system for capturing, displaying, and debugging application logs. Built with Objective-C and UIKit, deployed using the Nyxian toolchain.

## Overview

This app provides a developer-friendly console log management platform that allows users to send console.log messages from the Home screen and view them in real-time on the Console screen. The app features a clean and intuitive interface with tab-based navigation, automatic log ordering (newest first), and detailed debugging information including file location, line number, and function name for each log entry.

The log catcher system includes:

- **Home Screen** - Console log sender interface with text input and quick log buttons
- **Console Screen** - Real-time log viewer displaying all captured console.log messages
- **Log Management** - Temporary in-memory storage that automatically clears when app terminates
- **Debugging Support** - Detailed log information with file name, line number, and function name
- **Reverse Order Display** - Newest logs displayed at the top for easy access to recent entries
- **Log Formatting** - Timestamped logs with consistent formatting for readability
- **Auto-scroll** - Automatic scrolling to newest log when new entries are added
- **Log Interaction** - Tap to copy log messages to clipboard for external use
- **Clear Functionality** - Clear all logs with confirmation modal
- **Custom Modal** - Custom confirmation dialog for clearing logs (replaces UIAlertController)
- **Light/Dark Mode Support** - Automatic adaptation to system appearance using dynamic colors
- **Modern UI Components** - UIButtonConfiguration for all buttons (iOS 15+ API)

## Requirements

- iOS 17.0 or later
- Apple Developer Account (free or paid)
- Nyxian IDE installed on your iOS device
- Certificate for signing the app

## Features

- Send console.log messages from Home screen with text input field
- Quick log buttons for sending predefined log messages (Hello World!, Test Log, Debug Info, Error Message)
- Real-time log display in Console screen with automatic updates
- Log ordering with newest entries displayed at the top
- Detailed debugging information including file name, line number, and function name
- Timestamped logs with hour, minute, and second precision
- Automatic scrolling to newest log when new entries are added
- Tap log entries to copy to clipboard for external use
- Clear all logs functionality with confirmation modal
- Empty state display when no logs are available
- Temporary log storage that clears when app terminates
- Custom modal implementation for confirmation dialogs
- Tab bar navigation between Home and Console screens
- Auto Layout constraints for responsive design
- Safe area handling for all iOS device sizes
- Light and dark mode support using system colors
- UIButtonConfiguration for modern button styling (iOS 15+)
- Smooth animations for feedback messages and modal presentations
- Keyboard dismissal with tap gesture and return key
- Scroll view support for content that exceeds screen height
- Visual feedback for successful log sending and copying operations

## Project Structure

```
.
├── AppDelegate.h                        # Application delegate header (UIApplicationDelegate)
├── AppDelegate.m                        # Application delegate implementation (window setup, root view controller initialization, log clearing on termination)
├── Main.m                               # Application entry point
├── Config/
│   ├── Project.plist                    # Project configuration (bundle ID, version, frameworks, linker flags)
│   └── Editor.plist                     # Editor settings
├── Controllers/
│   ├── TabBarController.h               # Tab bar controller header
│   ├── TabBarController.m               # Tab bar controller implementation (Home and Console tabs)
│   ├── Home/
│   │   ├── HomeViewController.h         # Home screen view controller header
│   │   └── HomeViewController.m         # Home screen implementation (log sender, text input, quick log buttons, feedback messages)
│   └── Console/
│       ├── ConsoleViewController.h      # Console screen view controller header
│       └── ConsoleViewController.m      # Console screen implementation (log display, table view, clear functionality, copy to clipboard)
├── Managers/
│   ├── ConsoleLogManager.h              # Console log manager header (singleton, log management, delegate protocol)
│   └── ConsoleLogManager.m              # Console log manager implementation (log storage, file/line/function tracking, timestamp formatting)
├── Views/
│   └── Components/
│       └── ConfirmModal/
│           ├── ConfirmModalView.h       # Confirm modal view header (custom modal implementation)
│           └── ConfirmModalView.m       # Confirm modal view implementation (modal presentation, animations, button actions)
└── Resources/                           # App resources (currently empty)
```

## Frameworks

- **Foundation** - Basic Objective-C classes and utilities (NSString, NSArray, NSMutableArray, NSDate, NSDateFormatter, NSNotificationCenter, dispatch_after, dispatch_get_main_queue)
- **UIKit** - User interface components (UIViewController, UILabel, UITextField, UIButton, UITableView, UIScrollView, UITabBarController, UINavigationController, UIButtonConfiguration, UIView animations, UIPasteboard)
- **CoreGraphics** - Basic drawing and graphics (CGAffineTransform for animations, CGSize, CGRect, CGColor)

## Deployment

This project uses [Nyxian](https://github.com/ProjectNyxian/Nyxian) for deployment. Nyxian is an iOS IDE that allows you to develop, compile, and run native iOS apps directly on unjailbroken iOS devices.

### Setup Instructions

1. Sign Nyxian using your Apple Developer certificate
2. Install Nyxian on your iOS device
3. Import the same certificate used for signing Nyxian
4. Open this project in Nyxian
5. Build and run the app

## Usage

1. Launch the app to see the Home screen with console log sender interface
2. Enter a console.log message in the text input field
3. Tap "Send Console.Log" button to send the log message
4. Alternatively, use quick log buttons to send predefined messages (Hello World!, Test Log, Debug Info, Error Message)
5. Navigate to Console tab to view all captured logs
6. Observe logs displayed in reverse order (newest at the top)
7. View detailed debugging information including file name, line number, and function name for each log
8. Tap on a log entry to copy it to clipboard
9. Use "Clear All" button to remove all logs (with confirmation)
10. Logs are automatically cleared when app terminates

## Technical Details

- **Language**: Objective-C
- **Memory Management**: ARC (Automatic Reference Counting)
- **Architecture**: MVC (Model-View-Controller)
- **Animation System**: UIView animations with CGAffineTransform
- **Layout System**: Auto Layout (NSLayoutConstraint) for flexible layouts
- **Button Styling**: UIButtonConfiguration (iOS 15+) for modern button API
- **Data Storage**: In-memory storage using NSMutableArray (temporary, cleared on app termination)
- **Bundle Identifier**: `com.example.logcatcher`
- **Minimum iOS Version**: 17.0
- **Log Format**: `[HH:mm:ss] FileName:LineNumber FunctionName - message`
- **Log Ordering**: Reverse order (newest first, inserted at index 0)
- **Delegate Pattern**: ConsoleLogManagerDelegate for real-time log updates
- **Custom Modal**: ConfirmModalView for confirmation dialogs (replaces UIAlertController)

## Home Screen Features

### Console Log Sender

- Text input field for entering custom log messages
- "Send Console.Log" button with UIButtonConfiguration styling
- Quick log buttons for sending predefined messages
- Visual feedback for successful log sending (green toast message)
- Error feedback for empty message input (red toast message)
- Keyboard dismissal with tap gesture and return key
- Scroll view support for content that exceeds screen height
- Auto Layout constraints for responsive design

### Quick Log Buttons

- Predefined log messages: "Hello World!", "Test Log", "Debug Info", "Error Message"
- Quick access buttons with plain button configuration
- Instant log sending without text input
- Visual feedback for successful log sending

### User Feedback

- Success feedback message: "Log sent successfully!" (green background)
- Error feedback message: "Please enter a message first" (red background)
- Animated toast messages with fade-in and fade-out animations
- Automatic message dismissal after display duration

## Console Screen Features

### Log Display

- Table view displaying all captured console.log messages
- Reverse order display (newest logs at the top, index 0)
- Automatic scrolling to newest log when new entries are added
- Automatic scrolling to top when view appears
- Alternate row background colors for better readability
- Multi-line log message support with dynamic cell height
- Empty state display when no logs are available
- Real-time log updates via delegate pattern

### Log Information

- Timestamp display with hour, minute, and second precision: `[HH:mm:ss]`
- File name display with last path component: `FileName.m`
- Line number display: `LineNumber`
- Function name display: `FunctionName`
- Complete log format: `[HH:mm:ss] FileName:LineNumber FunctionName - message`
- Example: `[14:30:25] HomeViewController.m:183 sendLogButtonTapped: - Hello World!`

### Log Interaction

- Tap log entry to copy to clipboard
- Visual feedback for successful copy operation (green toast message)
- "Clear All" button to remove all logs
- Confirmation modal for clearing logs (custom modal implementation)
- Log count display in table view rows

### Clear Functionality

- "Clear All" button with red background and white text
- Confirmation modal with title, message, and action buttons
- Cancel and Clear buttons in confirmation modal
- Automatic UI update after clearing logs
- Empty state display after clearing all logs

## Console Log Manager Features

The `ConsoleLogManager` implements:

- Singleton pattern for centralized log management
- In-memory log storage using NSMutableArray
- Log ordering with newest entries at the top (inserted at index 0)
- Timestamp formatting with NSDateFormatter (HH:mm:ss format)
- File, line, and function information tracking using compiler macros
- Delegate pattern for real-time log updates (ConsoleLogManagerDelegate)
- Automatic log clearing on app termination
- Thread-safe log operations with main queue delegate notifications
- Log format: `[HH:mm:ss] FileName:LineNumber FunctionName - message`
- Helper macro `ConsoleLog()` for easy log creation with file/line/function info

### ConsoleLog Macro

The `ConsoleLog` macro provides an easy way to create logs with automatic file, line, and function information:

```objective-c
ConsoleLog(@"Hello World!");
// Automatically includes: __FILE__, __LINE__, __FUNCTION__
```

### Log Methods

- `addLog:` - Add log message without file/line/function information
- `addLog:file:line:function:` - Add log message with detailed debugging information
- `clearLogs` - Remove all logs from memory
- `getAllLogs` - Retrieve all logs as immutable array

## Confirm Modal Features

The `ConfirmModalView` implements:

- Custom modal implementation (replaces UIAlertController)
- Background overlay with tap-to-dismiss functionality
- Modal container with rounded corners and shadow
- Title and message labels with configurable text
- Cancel and Confirm buttons with configurable titles
- Smooth animations for modal presentation and dismissal
- Scale animation for modal appearance (0.8x to 1.0x)
- Fade animation for modal dismissal
- Delegate pattern for handling confirmation actions
- Auto Layout constraints for responsive design

### Modal Configuration

- Customizable title text
- Customizable message text
- Customizable confirm button title
- Customizable cancel button title
- Delegate callback for confirmation result (confirmed or cancelled)

## Animation Details

### Feedback Message Animations

- **Fade In**: Fade-in animation with 0.3 second duration
- **Display Duration**: 1.5 seconds for success messages, 2.0 seconds for error messages
- **Fade Out**: Fade-out animation with 0.3 second duration
- **Auto Dismissal**: Automatic removal from view hierarchy after animation

### Modal Animations

- **Presentation**: Scale animation from 0.8x to 1.0x (identity transform) with 0.3 second duration
- **Fade In**: Fade-in animation with 0.3 second duration
- **Dismissal**: Scale animation from 1.0x to 0.8x with 0.3 second duration
- **Fade Out**: Fade-out animation with 0.3 second duration

### Table View Animations

- **Auto Scroll**: Smooth scrolling animation to newest log (index 0)
- **Scroll Position**: UITableViewScrollPositionTop for newest log display
- **Animation Duration**: Standard table view scroll animation duration

## Button Configuration

All buttons use UIButtonConfiguration (iOS 15+) for modern button styling:

- **Filled Button Configuration**: Used for primary actions (Send Console.Log, Clear All)
- **Plain Button Configuration**: Used for secondary actions (Quick Log buttons, Cancel button)
- **Content Insets**: NSDirectionalEdgeInsets for padding (supports RTL)
- **Title Text Attributes**: Custom font styling with titleTextAttributesTransformer
- **Base Colors**: baseForegroundColor and baseBackgroundColor for styling
- **Corner Radius**: CALayer cornerRadius for rounded corners
- **Clips to Bounds**: clipsToBounds = YES for proper corner radius rendering

### Button Styling

- Primary buttons: Filled configuration with system blue/red background
- Secondary buttons: Plain configuration with secondary system background
- Button text: Semibold font weight for primary actions
- Button padding: Consistent content insets for all buttons
- Button height: Minimum 44 points for touch targets (HIG recommendation)

## Notes

- CoreGraphics framework is REQUIRED for CGAffineTransform animations. Always include `-framework CoreGraphics` in linker flags in Project.plist
- UIButtonConfiguration is REQUIRED for all buttons (iOS 15+). Never use deprecated contentEdgeInsets, titleEdgeInsets, or imageEdgeInsets
- All UI elements use Auto Layout constraints for flexible layouts that adapt to different screen sizes
- Safe area insets are used for proper layout on devices with notches and status bars
- The app supports both light and dark mode using system dynamic colors (systemBackgroundColor, labelColor, secondaryLabelColor)
- Logs are stored temporarily in memory and automatically cleared when app terminates (applicationWillTerminate)
- File, line, and function information is automatically captured using compiler macros (**FILE**, **LINE**, **FUNCTION**)
- ConsoleLogManager uses delegate pattern for real-time log updates to ConsoleViewController
- Custom modal (ConfirmModalView) is used instead of UIAlertController for better UX and consistency
- All animations use UIView animateWithDuration:animations: for smooth transitions
- CGAffineTransform is used for scale animations in modal presentations
- Table view automatically scrolls to top (newest log) when new entries are added
- Log entries can be copied to clipboard by tapping on them
- Empty state is displayed when no logs are available
- Visual feedback messages use animated toast notifications with automatic dismissal
- Keyboard dismissal is handled with tap gesture recognizer and return key
- Scroll view is used in Home screen for content that exceeds screen height
- All buttons use UIButtonConfiguration with proper content insets and styling
- Log format includes timestamp, file name, line number, function name, and message for comprehensive debugging information
- Reverse order display ensures newest logs are always visible at the top of the list
- Automatic log clearing on app termination ensures temporary storage behavior
- Delegate notifications are performed on main queue for thread-safe UI updates
- ConsoleLog macro provides convenient way to create logs with automatic debugging information
