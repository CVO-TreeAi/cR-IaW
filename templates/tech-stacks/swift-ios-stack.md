# Tech Stack: Swift iOS Native Application

## Core Technology Stack

### Platform & Language
- **Language**: Swift 5.9+
- **Platform**: iOS 17.0+ (minimum deployment target)
- **IDE**: Xcode 15.0+
- **Package Manager**: Swift Package Manager (SPM)

### Apple Frameworks (Primary)
- **SwiftUI**: Declarative UI framework
- **UIKit**: When UIKit interop needed
- **Combine**: Reactive programming
- **Core Data**: Local persistence
- **CloudKit**: iCloud sync and storage
- **StoreKit 2**: In-app purchases and subscriptions

### Architecture Patterns
- **MVVM**: Model-View-ViewModel
- **Repository Pattern**: Data layer abstraction
- **Coordinator Pattern**: Navigation flow
- **Dependency Injection**: Using property wrappers

### Data & Storage
- **Local Database**: Core Data with CloudKit sync
- **User Defaults**: Small user preferences
- **Keychain**: Secure credential storage
- **File System**: Documents directory for files
- **Cache**: URLCache for network responses

### Networking
- **URLSession**: Native networking
- **Async/Await**: Modern concurrency
- **Actors**: Thread-safe data access
- **JSON**: Codable protocol for parsing

### AI Integration (Anthropic Exclusive)
- **Claude API**: Direct REST API integration
- **Implementation**: Custom Swift client
- **Features**:
  - Text generation
  - Code assistance
  - Content moderation
  - Conversational AI
- **No other LLM providers**

### Authentication & User Management
- **Sign in with Apple**: Primary authentication
- **Keychain Services**: Secure token storage
- **Local Biometrics**: Face ID/Touch ID
- **CloudKit**: User record management

### Apple Services Integration
- **Push Notifications**: APNs
- **HealthKit**: Health data (if applicable)
- **HomeKit**: Smart home (if applicable)
- **SiriKit**: Voice commands
- **Widgets**: Home screen widgets
- **App Clips**: Lightweight app experiences

### Testing
- **XCTest**: Unit and UI testing
- **TestFlight**: Beta distribution
- **Xcode Cloud**: CI/CD

### Analytics & Monitoring
- **App Analytics**: Apple's built-in
- **MetricKit**: Performance monitoring
- **OSLog**: Structured logging

### Design System
- **SF Symbols**: Apple's icon library
- **Human Interface Guidelines**: Apple's design standards
- **Dynamic Type**: Accessibility font scaling
- **Dark Mode**: Automatic theme support
- **Accessibility**: VoiceOver, Dynamic Type, etc.

## Development Guidelines

### Code Organization
```
ProjectName/
├── App/
│   ├── ProjectNameApp.swift
│   └── AppDelegate.swift
├── Models/
│   ├── DataModels/
│   └── ViewModels/
├── Views/
│   ├── Screens/
│   ├── Components/
│   └── Modifiers/
├── Services/
│   ├── NetworkService/
│   ├── DataService/
│   └── AnthropicService/
├── Resources/
│   ├── Assets.xcassets
│   └── Localizable.strings
└── Utilities/
    ├── Extensions/
    └── Helpers/
```

### Best Practices
- Use `@StateObject`, `@ObservedObject`, `@EnvironmentObject` appropriately
- Implement proper error handling with Result types
- Use async/await for all asynchronous operations
- Follow Apple's Swift API Design Guidelines
- Implement comprehensive accessibility features
- Use SwiftLint for code consistency

### Security Considerations
- Never store API keys in code
- Use Keychain for sensitive data
- Implement certificate pinning for API calls
- Enable App Transport Security
- Use encryption for local sensitive data

### Performance Optimization
- Lazy loading for views and data
- Image caching strategies
- Background task management
- Memory management with weak references
- Instruments profiling

### Distribution
- **App Store**: Primary distribution
- **TestFlight**: Beta testing
- **Enterprise**: If applicable
- **App Store Connect API**: Automation

## External API Policy
- **Anthropic Claude API**: Exclusive LLM provider
- **Apple Services**: All Apple APIs allowed
- **Third-party APIs**: Strictly limited, require justification
- **No competing LLM services**

## Documentation Standards
- Swift DocC for code documentation
- README with setup instructions
- CHANGELOG for version history
- Architecture decision records (ADRs)
- API documentation for services

## Version Control
- Git with feature branch workflow
- Semantic versioning (MAJOR.MINOR.PATCH)
- Tag releases in Git
- Keep .xcodeproj files in sync

## Deployment Checklist
- [ ] Code signing configured
- [ ] Provisioning profiles updated
- [ ] Info.plist permissions described
- [ ] App Store screenshots prepared
- [ ] Privacy policy updated
- [ ] App Store description written
- [ ] TestFlight beta tested
- [ ] Crash-free rate acceptable
- [ ] Performance metrics acceptable
- [ ] Accessibility tested

## Notes
- This stack prioritizes native Apple technologies
- Minimal external dependencies for maximum stability
- Focus on privacy and security
- Optimized for latest iOS features
- Anthropic API as sole AI provider