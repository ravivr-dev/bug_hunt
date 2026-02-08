# Bug Hunt - Flutter Technical Interview Assignment

Welcome to the **Bug Hunt** technical interview! This Flutter application intentionally contains several bugs and poor practices that you need to identify, fix, and verify.

## 🎯 Objective

Your mission is to **stabilize this Flutter application** by:

1. Identifying crashes and incorrect behaviors
2. Finding and fixing race conditions
3. Removing duplicate API calls
4. Improving overall reliability and performance
5. Fixing memory leaks and lifecycle issues

## 📱 App Overview

This is a Clean Architecture Flutter app with two main features:

1. **Posts Tab**: Displays posts from JSONPlaceholder API with pagination and pull-to-refresh
2. **Repo Search Tab**: Searches GitHub repositories with debounced search and infinite scroll

### APIs Used
- **JSONPlaceholder**: `https://jsonplaceholder.typicode.com/posts`
- **GitHub Search**: `https://api.github.com/search/repositories`

## 🚀 Getting Started

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run

# Run on a specific device
flutter run -d <device_id>
```

### Requirements
- Flutter SDK (latest stable)
- Dart 3.x
- iOS Simulator / Android Emulator / Physical Device

## 📦 Project Structure

```
lib/
├── features/
│   ├── data/          # Data layer (models, datasources, repository implementations)
│   ├── domain/        # Business logic (entities, repository interfaces, use cases)
│   └── presentation/  # UI layer (pages, widgets, cubits)
├── core/
│   ├── network/       # Dio HTTP client configuration
│   ├── error/         # Error handling (failures, exceptions)
│   ├── utils/         # Constants and utilities
│   └── di/            # Dependency injection (GetIt)
└── routes/            # Navigation (GoRouter)
```

## 📋 Deliverables

### 1. Fixed Code
Submit your updated codebase with all identified bugs fixed.

### 2. Bug Report Document
Create a document with the following format for each bug found:

| Field | Description |
|-------|-------------|
| **Issue** | Brief description of the bug |
| **Location** | File path and function/method name |
| **Root Cause** | Technical explanation of why the bug occurs |
| **Fix** | Summary of the changes made |
| **Verification** | How you verified the fix works |

### 3. AI Prompt Log (Optional but Recommended)
If you used AI assistance, document:
- What prompts you used
- How you verified AI suggestions
- What you changed from AI's recommendations

## ✅ Verification Requirements

For each fix, provide **proof of verification**:

- **Console logs** showing the issue before/after
- **Screenshots** of UI issues fixed
- **Steps to reproduce** the original bug
- **Test cases** (optional but appreciated)

## ⏱ Time Box

**Recommended time**: 60-90 minutes

Focus on:
1. Finding the most impactful bugs first
2. Quality of fixes over quantity
3. Proper verification of each fix

## 💡 Hints

- Pay attention to **widget lifecycle**
- Check for **async operation handling**
- Look at **state management patterns**
- Consider **error handling flows**
- Watch for **memory leaks**
- Check **pagination logic**

## 🔧 Tech Stack

| Package | Purpose |
|---------|---------|
| `dio` | HTTP client |
| `flutter_bloc` | State management (Cubit) |
| `equatable` | Value equality |
| `get_it` | Dependency injection |
| `go_router` | Navigation |
| `shared_preferences` | Local persistence |

## 📝 Evaluation Criteria

You will be evaluated on:

1. **Debugging Approach**: How systematically you identify bugs
2. **Fix Quality**: Correctness and elegance of solutions
3. **Verification**: Thoroughness of testing and proof
4. **Code Quality**: Clean, maintainable fixes
5. **Time Management**: Prioritization of critical issues

---

Good luck! 🍀
