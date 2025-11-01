# Crime Report Management System - API Endpoints

## Base URL
- Development: `http://localhost:8000`
- Production: `https://your-domain.com`

## Authentication Endpoints

### POST /auth/register
Register a new user account.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123",
  "full_name": "John Doe",
  "phone": "+1-555-0123",
  "address": "123 Main St, City, State"
}
```

**Response:**
```json
{
  "id": 1,
  "email": "user@example.com",
  "full_name": "John Doe",
  "phone": "+1-555-0123",
  "address": "123 Main St, City, State",
  "role": "user",
  "created_at": "2024-01-01T00:00:00Z",
  "is_active": true
}
```

### POST /auth/login
Login with email and password.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9...",
  "refresh_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9...",
  "token_type": "bearer"
}
```

### POST /auth/refresh
Refresh access token using refresh token.

**Request Body:**
```json
{
  "refresh_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9..."
}
```

## Complaint Endpoints

### POST /complaints/register
Register a new complaint (requires authentication).

**Request:** Form Data
- `title`: string (required)
- `description`: string (required)
- `incident_date`: string (ISO format, required)
- `incident_location`: string (required)
- `complaint_type`: string (required)
- `priority`: string (optional, default: "medium")
- `witnesses`: string (optional)
- `images`: file[] (optional)

### GET /complaints/
Get all complaints (police/admin only).

**Query Parameters:**
- `status`: string (optional) - Filter by status

### GET /complaints/my
Get current user's complaints.

### GET /complaints/{complaint_id}
Get specific complaint details.

### POST /complaints/{complaint_id}/approve
Approve a complaint (police/admin only).

**Request Body:**
```json
{
  "crime_type": "Petty Theft"
}
```

### POST /complaints/{complaint_id}/reject
Reject a complaint (police/admin only).

## User Endpoints

### GET /users/profile
Get current user profile.

### PUT /users/profile
Update current user profile.

**Request Body:**
```json
{
  "full_name": "Updated Name",
  "phone": "+1-555-9999",
  "address": "New Address"
}
```

### GET /users/
Get all users (admin only).

### POST /users/create
Create new user (admin only).

## Analytics Endpoints

### GET /analytics/
Get system analytics (police/admin only).

**Response:**
```json
{
  "totalComplaints": 150,
  "complaintsByStatus": {
    "pending": 45,
    "approved": 80,
    "rejected": 25
  },
  "complaintsByCategory": {
    "Theft/Burglary": 60,
    "Assault/Violence": 30,
    "Vandalism/Property Damage": 25
  },
  "complaintsByPriority": {
    "low": 40,
    "medium": 70,
    "high": 30,
    "urgent": 10
  }
}
```

## Notification Endpoints

### GET /notifications/
Get user notifications.

### POST /notifications/{notification_id}/read
Mark notification as read.

## Utility Endpoints

### GET /complaint-categories/
Get available complaint categories and crime types.

**Response:**
```json
{
  "categories": [
    "Theft/Burglary",
    "Assault/Violence",
    "Vandalism/Property Damage"
  ],
  "crimeTypes": {
    "Theft/Burglary": ["Petty Theft", "Grand Theft", "Burglary"],
    "Assault/Violence": ["Simple Assault", "Aggravated Assault"]
  }
}
```

### GET /audit-logs/
Get audit logs (admin only).

**Query Parameters:**
- `limit`: integer (optional, default: 100)

## Authentication

All protected endpoints require a Bearer token in the Authorization header:

```
Authorization: Bearer <access_token>
```

## Error Responses

All endpoints return consistent error responses:

```json
{
  "detail": "Error message description"
}
```

Common HTTP status codes:
- `400`: Bad Request
- `401`: Unauthorized
- `403`: Forbidden
- `404`: Not Found
- `422`: Validation Error
- `500`: Internal Server Error

## Database Schema

### Users Table
- `id`: Primary key
- `email`: Unique email address
- `password`: Hashed password
- `full_name`: User's full name
- `phone`: Phone number
- `address`: Address
- `role`: user/police/admin
- `created_at`: Creation timestamp
- `is_active`: Account status

### Complaints Table
- `id`: Primary key
- `title`: Complaint title
- `description`: Detailed description
- `incident_date`: When incident occurred
- `incident_location`: Where incident occurred
- `complaint_type`: Category of complaint
- `status`: pending/approved/rejected/under_review
- `crime_type`: Specific crime classification
- `priority`: low/medium/high/urgent
- `images`: JSON array of image paths
- `witnesses`: Witness information
- `user_id`: Foreign key to users
- `approved_by`: Foreign key to approving officer
- `created_at`: Creation timestamp
- `updated_at`: Last update timestamp