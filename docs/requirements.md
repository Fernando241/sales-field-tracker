# Requirements

## Product Name

Sales Field Tracker

## Product Description

Offline-first mobile application for tracking field sales activities and business performance.

## Target User

Single user.

Personal use.

## Functional Requirements

### Daily Session

The user must be able to:

* Define daily sales goal
* Define daily attempts goal

### Sales Attempts

For each attempt the user must be able to register:

* Attempt number
* Date
* Time
* Route
* Strategy
* Products sold
* Quantity per product
* Sale value

### Products

The user must be able to:

* Create products
* Edit products
* Define product price

Price changes must not affect historical sales.

### Routes

The user must be able to:

* Create routes
* Edit routes

### Strategies

The user must be able to:

* Create strategies
* Edit strategies

### Expenses

The user must be able to register:

* Item
* Description
* Value

### Reports

#### Daily

* Total sales
* Total expenses
* Net profit
* Attempts count
* Average per attempt
* Goal achievement

#### Weekly

* Total sales
* Total expenses
* Net profit
* Best route
* Best strategy

#### Monthly

* Trends
* Comparisons
* Productivity analysis

### Business Intelligence

* Most productive hour
* Most productive route
* Most productive strategy
* Daily averages
* Weekly averages

## Business Rules

* Application works completely offline
* Single user only
* No authentication
* No internet required
* Historical records cannot be edited
* Historical records cannot be deleted
* Product catalog can be updated
* Price changes must not affect historical records
* A sales attempt may contain multiple products
