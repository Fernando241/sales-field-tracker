# Architecture

## Architecture Style

Feature-based architecture with progressive separation of responsibilities.

## Current Structure

lib/

├── app/
│   ├── routes/
│   └── theme/
│
├── features/
│   ├── sales/
│   ├── expenses/
│   ├── dashboard/
│   └── settings/
│
├── shared/
│   ├── widgets/
│   ├── constants/
│   └── utils/
│
└── main.dart

## Persistence

SQLite

## Architectural Evolution

### Level 1

Flutter Fundamentals

- Widgets
- Screens
- Navigation

### Level 2

Persistence

- SQLite
- Models
- Repositories

### Level 3

Architecture

- Services
- Repositories
- Separation of concerns

### Level 4

Scalability

- Feature modules
- Reusable components
- Maintainable codebase