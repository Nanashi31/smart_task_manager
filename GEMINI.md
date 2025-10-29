# Smart Task Manager

## Project Overview

In this project, you'll build a **Smart Task Manager** app that demonstrates real-world mobile development patterns. The app will focus on two key operations:
- **POST**: Registering new tasks.
- **GET**: Retrieving task details.

This mirrors common scenarios in modern mobile development, such as:
- User registration followed by profile retrieval.
- Creating a post and fetching associated comments.

## Features

### Task Management
- **Task Creation**: Allows users to register new tasks.
- **Task Retrieval**: Enables users to fetch details of a task they've created or are interested in.

## Architectural Decisions

- **Feature-First Architecture**: This approach will allow the development of features in isolation, promoting modularity and better organization of the codebase.
- **Clean Architecture**: The app will follow Clean Architecture principles, separating concerns between data, domain, and presentation layers to ensure scalability, testability, and maintainability.

## Learning Goals

By working on this project, you'll:
1. **Understand the HTTP Lifecycle**: Gain hands-on experience with making HTTP requests, handling responses, and understanding the flow of data between the client and server.
2. **Implement Error Handling**: Learn how to handle errors, such as network failures or invalid data, and how to present appropriate feedback to the user.

## Technologies Used

- **Flutter**: To build the mobile app.
- **Dart**: As the programming language.
- **HTTP package**: For making network requests.

## Future Enhancements

- Authentication for users.
- Task completion and prioritization features.
- Improved error handling and user feedback.
