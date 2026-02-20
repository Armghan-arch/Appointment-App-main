# 🚀 Quick Start Guide

## Why the web page isn't showing?

The web page isn't showing because we need to:
1. Set up the database connection
2. Start the backend server
3. Start the frontend server

## Step-by-Step Setup

### 1. Database Setup (Choose one option)

#### Option A: MongoDB Atlas (Recommended - Free)
1. Go to [MongoDB Atlas](https://www.mongodb.com/atlas)
2. Create a free account
3. Create a new cluster
4. Get your connection string
5. Update `backend/.env` file with your MongoDB Atlas connection string

#### Option B: Local MongoDB
1. Download MongoDB from [mongodb.com](https://www.mongodb.com/try/download/community)
2. Install and start MongoDB service
3. Keep the default connection string in `backend/.env`

### 2. Update Environment Variables

Edit `backend/.env` file and update these values:

```env
# Database (replace with your MongoDB connection string)
MONGODB_URI=mongodb+srv://username:password@cluster0.mongodb.net/appointment-booking

# JWT Secret (generate a random string)
JWT_SECRET=your_super_secret_jwt_key_here

# Email (optional for testing)
EMAIL_USER=your_email@gmail.com
EMAIL_PASS=your_app_password

# Stripe (optional for testing - use test keys)
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
```

### 3. Start the Application

Open **TWO** terminal windows:

#### Terminal 1 - Backend Server:
```bash
cd backend
npm run dev
```

#### Terminal 2 - Frontend Server:
```bash
cd frontend
npm start
```

### 4. Access the Application

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000

### 5. Test the Application

1. Go to http://localhost:3000
2. You should see the landing page
3. Try registering a new account
4. Book an appointment

## Sample Login Credentials

After running the seed script:
- **Admin**: admin@example.com / admin123
- **Customer**: john@example.com / password123

## Troubleshooting

### If you see "Cannot connect to database":
- Check your MongoDB connection string
- Make sure MongoDB is running (if using local)

### If you see "Module not found":
- Run `npm run install-all` again

### If the page is blank:
- Check browser console for errors
- Make sure both servers are running
- Check terminal for error messages

## Need Help?

1. Check the terminal output for error messages
2. Open browser developer tools (F12) and check console
3. Make sure both servers are running on ports 3000 and 5000
