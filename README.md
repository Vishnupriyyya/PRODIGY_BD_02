# User Management REST API

A professional REST API with MySQL database integration using Sequelize ORM, featuring secure configurations, validation, and comprehensive error handling.

## 🚀 Features

- **Database Integration**: MySQL with Sequelize ORM
- **Security**: Helmet, CORS, Rate Limiting
- **Validation**: Express-validator with custom error handling
- **Error Handling**: Comprehensive error middleware
- **Environment Configuration**: Secure .env file management
- **UUID Primary Keys**: Secure user identification
- **Professional Structure**: MVC pattern with middleware

## 📋 Prerequisites

- Node.js (v14 or higher)
- MySQL Server
- npm or yarn

## 🛠️ Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd user-management-api
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Database Setup**
   - Create a MySQL database named `user_management_db`
   - Update database credentials in `.env` file

4. **Environment Configuration**
   ```bash
   cp env.example .env
   ```
   Edit `.env` with your database credentials:
   ```env
   DB_HOST=localhost
   DB_PORT=3306
   DB_NAME=user_management_db
   DB_USER=root
   DB_PASSWORD=your_password_here
   ```

5. **Start the server**
   ```bash
   # Development mode
   npm run dev
   
   # Production mode
   npm start
   ```

## 📚 API Documentation

### Base URL
```
http://localhost:3000/api
```

### Endpoints

#### 1. Create User - POST /users
**Request:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "age": 30
}
```

**Response:**
```json
{
  "success": true,
  "message": "User created successfully",
  "data": {
    "id": "uuid-here",
    "name": "John Doe",
    "email": "john@example.com",
    "age": 30,
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

#### 2. Get All Users - GET /users
**Response:**
```json
{
  "success": true,
  "message": "Users retrieved successfully",
  "count": 2,
  "data": [
    {
      "id": "uuid-1",
      "name": "John Doe",
      "email": "john@example.com",
      "age": 30,
      "created_at": "2024-01-01T00:00:00.000Z",
      "updated_at": "2024-01-01T00:00:00.000Z"
    }
  ]
}
```

#### 3. Get Single User - GET /users/:id
**Response:**
```json
{
  "success": true,
  "message": "User retrieved successfully",
  "data": {
    "id": "uuid-here",
    "name": "John Doe",
    "email": "john@example.com",
    "age": 30,
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

#### 4. Update User - PUT /users/:id
**Request:**
```json
{
  "name": "John Updated",
  "email": "john.updated@example.com",
  "age": 31
}
```

**Response:**
```json
{
  "success": true,
  "message": "User updated successfully",
  "data": {
    "id": "uuid-here",
    "name": "John Updated",
    "email": "john.updated@example.com",
    "age": 31,
    "created_at": "2024-01-01T00:00:00.000Z",
    "updated_at": "2024-01-01T00:00:00.000Z"
  }
}
```

#### 5. Delete User - DELETE /users/:id
**Response:**
```json
{
  "success": true,
  "message": "User deleted successfully"
}
```

## 🔒 Validation Rules

### User Creation/Update
- **name**: Required, 2-100 characters
- **email**: Required, valid email format, unique
- **age**: Required, integer between 1-150

### UUID Validation
- All user IDs must be valid UUID v4 format

## ⚠️ Error Responses

### Validation Error (400)
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": [
    {
      "field": "email",
      "message": "Please enter a valid email address"
    }
  ]
}
```

### Not Found (404)
```json
{
  "success": false,
  "message": "User not found"
}
```

### Duplicate Email (400)
```json
{
  "success": false,
  "message": "Email already exists"
}
```

## 🏗️ Project Structure

```
├── config/
│   └── database.js          # Database configuration
├── controllers/
│   └── userController.js    # User CRUD operations
├── middleware/
│   ├── errorHandler.js      # Error handling middleware
│   └── validation.js        # Request validation
├── models/
│   └── User.js             # User model with Sequelize
├── routes/
│   └── userRoutes.js       # User API routes
├── .env                    # Environment variables
├── env.example            # Environment template
├── package.json           # Dependencies and scripts
├── server.js             # Main server file
└── README.md             # Documentation
```

## 🛡️ Security Features

- **Helmet**: Security headers
- **CORS**: Cross-origin resource sharing
- **Rate Limiting**: Request throttling
- **Input Validation**: Request sanitization
- **Error Handling**: Secure error responses

## 🧪 Testing

```bash
npm test
```

## 📝 Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `PORT` | Server port | 3000 |
| `NODE_ENV` | Environment | development |
| `DB_HOST` | Database host | localhost |
| `DB_PORT` | Database port | 3306 |
| `DB_NAME` | Database name | user_management_db |
| `DB_USER` | Database user | root |
| `DB_PASSWORD` | Database password | - |
| `RATE_LIMIT_WINDOW_MS` | Rate limit window | 900000 |
| `RATE_LIMIT_MAX_REQUESTS` | Max requests per window | 100 |

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📄 License

This project is licensed under the MIT License. 