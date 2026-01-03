# Personal Finance API

Rails API backend for a personal finance application.

## Database Schema

### Users
- `id` (primary key)
- `name` (string, required)
- `email` (string, required, unique)
- `password_digest` (string, required)
- `created_at`, `updated_at`

### Categories
- `id` (primary key)
- `user_id` (foreign key, required)
- `name` (string, required, unique per user)
- `description` (text, optional)
- `created_at`, `updated_at`

### Transactions
- `id` (primary key)
- `user_id` (foreign key, required)
- `category_id` (foreign key, required)
- `amount` (decimal, required, precision: 10, scale: 2)
- `description` (text, required)
- `transaction_date` (date, required)
- `transaction_type` (enum: expense=0, income=1, required)
- `created_at`, `updated_at`

### Budgets
- `id` (primary key)
- `user_id` (foreign key, required)
- `category_id` (foreign key, required)
- `amount` (decimal, required, precision: 10, scale: 2)
- `period_start` (date, required)
- `period_end` (date, required)
- `period_type` (enum: weekly=0, monthly=1, yearly=2, default: monthly)
- `created_at`, `updated_at`

## Setup

1. Install dependencies:
```bash
bundle install
```

2. Create and setup the database:
```bash
rails db:create
rails db:migrate
```

3. Start the server:
```bash
rails server
```

## API Endpoints

All endpoints are under `/api/v1/`:

- `GET /api/v1/users` - List all users
- `POST /api/v1/users` - Create a user
- `GET /api/v1/users/:id` - Get a user
- `PATCH /api/v1/users/:id` - Update a user
- `DELETE /api/v1/users/:id` - Delete a user

- `GET /api/v1/categories` - List categories (optional: `?user_id=1`)
- `POST /api/v1/categories` - Create a category
- `GET /api/v1/categories/:id` - Get a category
- `PATCH /api/v1/categories/:id` - Update a category
- `DELETE /api/v1/categories/:id` - Delete a category

- `GET /api/v1/transactions` - List transactions (optional: `?user_id=1&category_id=1&transaction_type=expense`)
- `POST /api/v1/transactions` - Create a transaction
- `GET /api/v1/transactions/:id` - Get a transaction
- `PATCH /api/v1/transactions/:id` - Update a transaction
- `DELETE /api/v1/transactions/:id` - Delete a transaction

- `GET /api/v1/budgets` - List budgets (optional: `?user_id=1&category_id=1`)
- `POST /api/v1/budgets` - Create a budget
- `GET /api/v1/budgets/:id` - Get a budget
- `PATCH /api/v1/budgets/:id` - Update a budget
- `DELETE /api/v1/budgets/:id` - Delete a budget

## Transaction Types

Transactions use an enum for `transaction_type`:
- `expense` (value: 0)
- `income` (value: 1)

## Key Gems

- **Rails 8.0** - Web framework
- **PostgreSQL** - Database
- **Puma 7.0** - Web server
- **JWT** - Token-based authentication
- **Kaminari** - Pagination
- **dotenv-rails** - Environment variables management
- **jbuilder** - JSON API responses
- **RSpec** - Testing framework
- **Factory Bot** - Test data generation
- **Shoulda Matchers** - Testing utilities
- **Rubocop** - Code style checker
- **Better Errors** - Enhanced error pages (development)
- **Annotate** - Model annotations

## Requirements

- Ruby 3.4.7
- PostgreSQL
- Rails 8.0

## Environment Variables

Create a `.env` file in the root directory with:

```
DATABASE_URL=postgresql://localhost/personal_finance_development
RAILS_ENV=development
SECRET_KEY_BASE=your_secret_key_base_here
JWT_SECRET_KEY=your_jwt_secret_key_here
```

