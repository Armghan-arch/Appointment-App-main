# Appointment Booking System

A full-stack appointment booking system built with the MERN stack (MongoDB, Express.js, React, Node.js). This system allows businesses to manage appointments, services, and customers with a modern, responsive interface.

## Features

### 🔐 Authentication & Authorization
- User registration and login
- JWT-based authentication
- Role-based access control (Admin vs Customer)
- Password hashing with bcrypt

### 📅 Appointment Management
- Book appointments with service selection
- Real-time availability checking
- Calendar integration with time slot selection
- Appointment status management (pending, confirmed, cancelled, completed, no-show)
- Automatic time slot generation based on service duration
- Conflict prevention for double-booking

### 💳 Payment Integration
- Stripe payment processing
- Payment intent creation and confirmation
- Refund management
- Payment history tracking

### 📧 Email Notifications
- Appointment confirmation emails
- Appointment reminder emails
- Cancellation notifications
- Nodemailer integration

### 👥 User Management
- Customer dashboard for appointment management
- Admin dashboard for system management
- User profile management
- Appointment cancellation and rescheduling

### 🛠️ Service Management
- CRUD operations for services
- Service categories and pricing
- Duration and buffer time configuration
- Service availability management

## Tech Stack

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB** - Database
- **Mongoose** - ODM for MongoDB
- **JWT** - Authentication
- **Stripe** - Payment processing
- **Nodemailer** - Email service
- **Moment.js** - Date/time manipulation

### Frontend
- **React** - UI library
- **React Router** - Client-side routing
- **TailwindCSS** - Styling framework
- **Axios** - HTTP client
- **React Calendar** - Calendar component
- **React Toastify** - Notifications
- **Lucide React** - Icons

## Project Structure

```
appointment-booking-system/
├── backend/
│   ├── models/           # Database models
│   ├── routes/           # API routes
│   ├── middleware/       # Custom middleware
│   ├── utils/            # Utility functions
│   ├── scripts/          # Database seeding
│   └── server.js         # Server entry point
├── frontend/
│   ├── src/
│   │   ├── components/   # React components
│   │   ├── pages/        # Page components
│   │   ├── context/      # React context
│   │   └── App.js        # Main app component
│   └── public/           # Static assets
└── README.md
```

## Installation & Setup

### Prerequisites
- Node.js (v14 or higher)
- MongoDB (local or cloud)
- Stripe account (for payments)
- Email service (Gmail, etc.)

### 1. Clone the Repository
```bash
git clone <repository-url>
cd appointment-booking-system
```

### 2. Install Dependencies
```bash
# Install root dependencies
npm install

# Install backend dependencies
cd backend
npm install

# Install frontend dependencies
cd ../frontend
npm install
```

### 3. Environment Configuration

Create a `.env` file in the backend directory:

```env
NODE_ENV=development
PORT=5000
MONGODB_URI=mongodb://localhost:27017/appointment-booking
JWT_SECRET=your_jwt_secret_key_here
JWT_EXPIRE=7d

# Email Configuration
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your_email@gmail.com
EMAIL_PASS=your_app_password

# Stripe Configuration
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
STRIPE_WEBHOOK_SECRET=whsec_your_webhook_secret

# Frontend URL
CLIENT_URL=http://localhost:3000
```

### 4. Database Setup
```bash
# Start MongoDB (if running locally)
mongod

# Seed the database with sample data
cd backend
npm run seed
```

### 5. Start the Application

#### Development Mode
```bash
# Start both frontend and backend concurrently
npm run dev

# Or start them separately:
# Backend (Terminal 1)
cd backend
npm run dev

# Frontend (Terminal 2)
cd frontend
npm start
```

#### Production Mode
```bash
# Build frontend
cd frontend
npm run build

# Start backend
cd ../backend
npm start
```

## API Documentation

### Authentication Endpoints
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - User login
- `GET /api/auth/me` - Get current user
- `PUT /api/auth/profile` - Update user profile
- `PUT /api/auth/change-password` - Change password

### Services Endpoints
- `GET /api/services` - Get all services
- `GET /api/services/:id` - Get single service
- `POST /api/services` - Create service (Admin)
- `PUT /api/services/:id` - Update service (Admin)
- `DELETE /api/services/:id` - Delete service (Admin)
- `PATCH /api/services/:id/toggle` - Toggle service status (Admin)

### Appointments Endpoints
- `GET /api/appointments/available-slots` - Get available time slots
- `POST /api/appointments` - Create appointment
- `GET /api/appointments/my-appointments` - Get user appointments
- `GET /api/appointments` - Get all appointments (Admin)
- `PATCH /api/appointments/:id/status` - Update appointment status (Admin)
- `PATCH /api/appointments/:id/cancel` - Cancel appointment

### Payment Endpoints
- `POST /api/payments/create-payment-intent` - Create payment intent
- `POST /api/payments/confirm` - Confirm payment
- `GET /api/payments/history` - Get payment history
- `POST /api/payments/refund` - Process refund (Admin)
- `POST /api/payments/webhook` - Stripe webhook handler

### Users Endpoints
- `GET /api/users` - Get all users (Admin)
- `GET /api/users/:id` - Get user by ID (Admin)
- `PUT /api/users/:id` - Update user (Admin)
- `DELETE /api/users/:id` - Delete user (Admin)
- `PATCH /api/users/:id/toggle` - Toggle user status (Admin)

## Sample Data

The seed script creates:
- 1 Admin user: `admin@example.com` / `admin123`
- 3 Customer users: `john@example.com` / `password123`
- 5 Sample services with different categories and pricing
- 3 Sample appointments

## Deployment

### Frontend (Vercel)
1. Connect your GitHub repository to Vercel
2. Set build command: `cd frontend && npm run build`
3. Set output directory: `frontend/build`
4. Add environment variables for API URL

### Backend (Render/Heroku)
1. Connect your GitHub repository
2. Set build command: `cd backend && npm install`
3. Set start command: `cd backend && npm start`
4. Add environment variables
5. Add MongoDB Atlas connection string

### Environment Variables for Production
```env
NODE_ENV=production
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/appointment-booking
JWT_SECRET=your_production_jwt_secret
STRIPE_SECRET_KEY=sk_live_your_live_stripe_key
STRIPE_PUBLISHABLE_KEY=pk_live_your_live_stripe_key
CLIENT_URL=https://your-frontend-domain.vercel.app
```

## Usage

### For Customers
1. Register or login to your account
2. Browse available services
3. Select a service and choose date/time
4. Provide contact information
5. Complete payment (if required)
6. Receive confirmation email
7. Manage appointments from dashboard

### For Administrators
1. Login with admin credentials
2. Access admin dashboard
3. Manage services, appointments, and users
4. Update appointment statuses
5. Process refunds if needed
6. View system statistics

## Security Features

- Password hashing with bcrypt
- JWT token authentication
- Input validation and sanitization
- CORS configuration
- Rate limiting (recommended for production)
- Secure payment processing with Stripe

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For support or questions, please open an issue in the GitHub repository.

## Future Enhancements

- [ ] SMS notifications
- [ ] Multi-language support
- [ ] Advanced reporting and analytics
- [ ] Mobile app
- [ ] Integration with calendar systems
- [ ] Recurring appointments
- [ ] Waitlist management
- [ ] Customer reviews and ratings
