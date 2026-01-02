# Smoothies Golang Backend

Backend API untuk aplikasi Smoothies menggunakan Go, Fiber, dan MySQL.

## Features

- 🔐 Authentication & Authorization (JWT)
- 👤 User Management (User & Admin roles)
- 🥤 Product Management
- 📦 Order Management
- 💳 Payment Processing
- 📊 Sales Analytics
- 📁 File Upload (Product images, Payment proofs)

## Tech Stack

- **Framework**: Fiber v2
- **Database**: MySQL with GORM
- **Authentication**: JWT
- **File Upload**: Multipart form handling
- **Environment**: dotenv

## API Endpoints

### Public Routes
- `POST /api/register` - User registration
- `POST /api/login` - User login
- `GET /api/products` - Get all products
- `GET /api/products/:id` - Get product by ID

### User Routes (Requires user token)
- `GET /api/user/dashboard` - User dashboard
- `GET /api/user/profile` - Get user profile
- `PUT /api/user/profile` - Update user profile
- `POST /api/user/orders` - Create new order
- `POST /api/user/orders/:id/payment` - Upload payment proof
- `POST /api/user/orders` - Get user order history

### Admin Routes (Requires admin token)
- `GET /api/admin/dashboard` - Admin dashboard
- `POST /api/admin/products` - Create product
- `PUT /api/admin/products/:id` - Update product
- `DELETE /api/admin/products/:id` - Delete product
- `GET /api/admin/orders` - Get all orders
- `PUT /api/admin/orders/:id/status` - Update order status
- `GET /api/admin/users` - Get all users
- `PUT /api/admin/payments/:id/verify` - Verify payment
- `GET /api/admin/sales/weekly` - Get weekly sales stats

## Setup

1. Clone repository
2. Copy `.env.example` to `.env` and configure
3. Install dependencies: `go mod tidy`
4. Run: `go run cmd/main.go`

## Environment Variables

```env
DB_USER=your_db_user
DB_PASS=your_db_password
DB_HOST=127.0.0.1
DB_PORT=3306
DB_NAME=smoothiesdb
JWT_SECRET=your_jwt_secret
APP_PORT=8081
```

## Docker Deployment

```bash
docker build -t smoothies-backend .
docker run -p 8081:8081 smoothies-backend
```

## Database Schema

- **Users**: User accounts with roles
- **Products**: Smoothie products with stock
- **Orders**: Customer orders
- **OrderItems**: Order line items
- **Payments**: Payment records with proofs
