# Architecture

## Architecture Style

Feature-based architecture with progressive separation of responsibilities.

## Current Structure

lib/

├── app/
│ ├── routes/
│ └── theme/
│
├── features/
│ ├── sales/
│ ├── expenses/
│ ├── dashboard/
│ └── settings/
│
├── shared/
│ ├── widgets/
│ ├── constants/
│ └── utils/
│
└── main.dart

## Database Layer

Database Engine:

- SQLite

Packages:

- sqflite
- sqflite_common_ffi
- path

Architecture:

lib/
├── app/
├── features/
└── shared/
└── database/
├── database_constants.dart
├── database_service.dart
└── migrations/
└── migration_v1.dart

Components:

- DatabaseConstants
- DatabaseService
- MigrationV1

Current Version:

- Database Version 1

Design Principles:

- Offline First
- Historical Data Preservation
- Soft Catalog Management
- Snapshot-based Sales Records
- Feature-based Architecture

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
