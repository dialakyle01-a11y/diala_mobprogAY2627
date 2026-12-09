# Lab Activity 0A: Flutter Installation and Project Setup

**Name:** Kyle Reinne S. Diala  
**Section:** INF246MWA  
**Date:** December 9, 2026  
**Project Name:** diala_mobprog

## Laboratory Discussion

During the installation and configuration of Flutter, I successfully installed Flutter SDK version 3.50.2 on my macOS computer. However, upon running the `flutter doctor` command, I encountered issues involving missing Android command-line tools, unverified Android SDK licenses, incomplete Xcode installation, and missing CocoaPods.

To address these issues for my initial laboratory activity, I used Google Chrome as my testing platform because it was successfully recognized by Flutter. This allowed me to proceed without immediately configuring the Android and iOS development environments.

Through this activity, I learned how to install and configure Flutter, verify development requirements, create a Flutter project, and run an application using an available testing platform. I also gained an understanding of the importance of SDKs, dependencies, and proper project organization.

For future Flutter development, I will regularly execute `flutter doctor`, maintain updated development tools, organize my project files, review error messages, and use GitHub for version control and documentation.

## Development Environment

- Operating System: macOS
- Flutter SDK: 3.50.2
- Code Editor: Visual Studio Code
- Testing Platform: Google Chrome
- Programming Language: Dart
- Version Control: Git and GitHub

## Lab Activity 0B: Discussion

### Experience in Creating and Running the Application

During this laboratory activity, I used my previously configured Flutter development environment to create and execute a Flutter application. I became more familiar with Visual Studio Code, the Flutter project structure, and the `main.dart` file. I selected Google Chrome as my testing platform because it was readily available and compatible with my current configuration.

### Challenges Encountered

I encountered minor challenges involving dependencies, SDK configuration, and device selection. After executing `flutter pub get`, I received a notification that three packages had newer versions incompatible with the current dependency constraints. However, all required dependencies were successfully installed. I also encountered limitations in the Android and iOS development environments, which is why I selected Chrome as my testing device.

### Errors and Troubleshooting

Upon executing `flutter analyze`, I encountered an informational issue indicating that the `package:flutter/material.dart` import was deprecated. I identified the affected line in the source code and reviewed the recommended replacement. I also used `flutter devices` to verify the available testing platforms and ensure that Chrome was properly detected.

### Learning and Insights

Through this activity, I learned how to manage Flutter dependencies, analyze source code, identify available devices, and execute Flutter applications. I also gained a better understanding of the importance of SDK compatibility, debugging, and reviewing terminal messages to identify potential issues.

### Best Practices for Future Development

For future mobile development activities, I will regularly verify my development environment using `flutter doctor`, manage dependencies carefully, and use `flutter analyze` to identify source code issues. I will also maintain an organized project structure, test applications before submission, document encountered errors, and use GitHub for version control and project management.

## Lab Activity 1A: Discussion

During this laboratory activity, I developed a Facebook-style newsfeed application by organizing the Flutter project into separate screens, reusable widgets, and constant files. This approach improved the organization, readability, and maintainability of the source code.

I integrated images into `newsfeed_card.dart` using the `Image.asset()` widget and declared the image asset in `pubspec.yaml`. I used the `hasImage` and `imagePath` parameters to control the dynamic display of images. When a post contains an image, the corresponding asset is displayed. When no image is required, the image section is omitted. A placeholder is displayed when an image is expected but unavailable.

During development, I encountered undefined identifier errors caused by incomplete Dart files. I resolved these errors by completing the necessary source code and ensuring that the files were properly imported. I also encountered an HTTP 404 error when loading an image asset. I resolved this by checking the asset path, configuring `pubspec.yaml`, and rebuilding the Flutter application.

Additionally, I implemented customized profile avatars using the `CircleAvatar` widget and reusable action widgets for the Like, Comment, and Share buttons. The Like and Comment features demonstrate how state management allows the application interface to respond dynamically to user interactions.

Through this activity, I learned the importance of proper file structuring, reusable widgets, conditional rendering, asset management, and troubleshooting. These practices will help me develop more organized and maintainable Flutter applications in the future.