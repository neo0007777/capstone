# Authentication App with JWT

A full-stack authentication application with Login and Signup functionality using JWT (JSON Web Tokens) in Node.js.

## 🚀 Live Demo

- **Frontend**: [https://your-frontend-app.netlify.app](https://your-frontend-app.netlify.app) *(Update with your hosted URL)*
- **Backend API**: [https://your-backend-app.onrender.com](https://your-backend-app.onrender.com) *(Update with your hosted URL)*
- **Health Check**: [https://your-backend-app.onrender.com/health](https://your-backend-app.onrender.com/health)

> **Note**: Replace the URLs above with your actual deployed URLs after deployment.

## Features

- ✅ User Registration (Signup)
- ✅ User Login
- ✅ JWT-based Authentication
- ✅ Protected Routes
- ✅ Modern React Frontend
- ✅ Express.js Backend
- ✅ MySQL Database
- ✅ Docker Support for Easy Deployment

## Tech Stack

### Frontend
- React 18
- React Router DOM
- Axios
- Modern CSS with Gradient UI

### Backend
- Node.js
- Express.js
- PostgreSQL with Prisma ORM
- JWT (jsonwebtoken)
- bcryptjs for password hashing
- express-validator for input validation

### Database
- PostgreSQL with Prisma ORM (Production)
- SQLite (Local Development - optional)

## Project Structure

```
.
├── backend/
│   ├── config/
│   │   └── database.js
│   ├── controllers/
│   │   └── authController.js
│   ├── middleware/
│   │   └── auth.js
│   ├── prisma/
│   │   └── schema.prisma
│   ├── routes/
│   │   └── authRoutes.js
│   ├── utils/
│   │   └── auth.js
│   ├── server.js
│   ├── package.json
│   └── Dockerfile
├── frontend/
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   ├── context/
│   │   └── App.js
│   ├── package.json
│   ├── Dockerfile
│   └── nginx.conf
├── docker-compose.yml
└── README.md
```

## Getting Started

### Prerequisites

- Node.js (v18 or higher)
- PostgreSQL (for production) or SQLite (for local development)
- npm or yarn
- Git (for deployment)

### Local Development Setup

#### 1. Backend Setup

```bash
cd backend
npm install
```

Create a `.env` file in the `backend` directory:

```env
PORT=5001
DATABASE_URL=file:./dev.db
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
JWT_EXPIRE=7d
NODE_ENV=development
FRONTEND_URL=http://localhost:3000
```

Set up Prisma:
```bash
# Generate Prisma Client
npm run prisma:generate

# Push schema to database (creates tables)
npm run prisma:push
```

Start the backend server:
```bash
npm run dev
```

The backend will run on `http://localhost:5001`

#### 2. Frontend Setup

```bash
cd frontend
npm install
```

Create a `.env` file in the `frontend` directory (optional, defaults to localhost):

```env
REACT_APP_API_URL=http://localhost:5001/api
```

Start the frontend development server:
```bash
npm start
```

The frontend will run on `http://localhost:3000`

### Docker Deployment (Recommended)

#### Using Docker Compose

1. Create a `.env` file in the root directory:

```env
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
```

2. Build and start all services:

```bash
docker-compose up -d
```

This will start:
- SQLite file database
- Backend API on port 5001
- Frontend on port 3000

3. Access the application:
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5001
   - Health Check: http://localhost:5001/health

4. Stop all services:

```bash
docker-compose down
```

5. Stop and remove volumes (clears database):

```bash
docker-compose down -v
```

## API Endpoints

### Authentication Routes

#### POST `/api/auth/signup`
Register a new user

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "user_id",
    "name": "John Doe",
    "email": "john@example.com"
  }
}
```

#### POST `/api/auth/login`
Login user

**Request Body:**
```json
{
  "email": "john@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "user_id",
    "name": "John Doe",
    "email": "john@example.com"
  }
}
```

#### GET `/api/auth/me`
Get current user (Protected Route)

**Headers:**
```
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "user": {
    "id": "user_id",
    "name": "John Doe",
    "email": "john@example.com"
  }
}
```

## Environment Variables

### Backend (.env)
- `PORT` - Server port (default: 5001)
- `DATABASE_URL` - PostgreSQL connection string (required for production)
- `JWT_SECRET` - Secret key for JWT signing (change in production! min 32 characters)
- `JWT_EXPIRE` - JWT expiration time (default: 7d)
- `NODE_ENV` - Environment (development/production)
- `FRONTEND_URL` - Frontend URL for CORS (required for production)

### Frontend (.env)
- `REACT_APP_API_URL` - Backend API URL (required for production, e.g., `https://your-backend.onrender.com/api`)

## Security Features

- Password hashing with bcryptjs
- JWT token-based authentication
- Input validation with express-validator
- Protected routes with middleware
- CORS enabled
- Environment variable configuration

## Production Deployment

### Step-by-Step Deployment Guide

#### 1. Database Deployment (PostgreSQL)

**Option A: Render PostgreSQL (Recommended)**
1. Go to [Render](https://render.com)
2. Create a new PostgreSQL database
3. Copy the connection string (Internal Database URL)
4. Save it for backend deployment

**Option B: Railway PostgreSQL**
1. Go to [Railway](https://railway.app)
2. Create a new PostgreSQL database
3. Copy the connection string
4. Save it for backend deployment

**Option C: Supabase (Free Tier)**
1. Go to [Supabase](https://supabase.com)
2. Create a new project
3. Go to Settings > Database
4. Copy the connection string
5. Save it for backend deployment

#### 2. Backend Deployment (Render/Railway)

**Deploy to Render:**
1. Go to [Render](https://render.com)
2. Click "New +" > "Web Service"
3. Connect your GitHub repository
4. Select the `backend` folder
5. Configure:
   - **Build Command**: `npm install && npx prisma generate`
   - **Start Command**: `npm start`
   - **Environment Variables**:
     - `DATABASE_URL`: Your PostgreSQL connection string
     - `JWT_SECRET`: Generate a strong secret (min 32 characters)
     - `JWT_EXPIRE`: `7d`
     - `NODE_ENV`: `production`
     - `PORT`: `5001` (or leave empty so platform sets it automatically)
     - `FRONTEND_URL`: Your frontend URL (e.g., `https://your-app.netlify.app`)
6. Click "Create Web Service"
7. Wait for deployment to complete
8. Copy your backend URL (e.g., `https://your-backend.onrender.com`)

**Deploy to Railway:**
1. Go to [Railway](https://railway.app)
2. Click "New Project" > "Deploy from GitHub"
3. Select your repository
4. Add PostgreSQL database service
5. Configure environment variables (same as above)
6. Deploy

#### 3. Frontend Deployment (Netlify/Vercel)

**Deploy to Netlify:**
1. Go to [Netlify](https://netlify.com)
2. Click "Add new site" > "Import an existing project"
3. Connect your GitHub repository
4. Configure:
   - **Base directory**: `frontend`
   - **Build command**: `npm run build`
   - **Publish directory**: `build`
   - **Environment Variables**:
     - `REACT_APP_API_URL`: Your backend URL + `/api` (e.g., `https://your-backend.onrender.com/api`)
5. Click "Deploy site"
6. Wait for deployment to complete
7. Copy your frontend URL (e.g., `https://your-app.netlify.app`)

**Deploy to Vercel:**
1. Go to [Vercel](https://vercel.com)
2. Click "Import Project"
3. Connect your GitHub repository
4. Configure:
   - **Root Directory**: `frontend`
   - **Build Command**: `npm run build`
   - **Output Directory**: `build`
   - **Environment Variables**:
     - `REACT_APP_API_URL`: Your backend URL + `/api`
5. Click "Deploy"
6. Wait for deployment to complete
7. Copy your frontend URL

#### 4. Update Backend CORS Configuration

After frontend deployment, update the backend `FRONTEND_URL` environment variable:
1. Go to your backend service (Render/Railway)
2. Update environment variable:
   - `FRONTEND_URL`: Your frontend URL (e.g., `https://your-app.netlify.app`)
3. Redeploy the backend

#### 5. Database Setup

After backend deployment, run Prisma migrations:
1. SSH into your backend service or use Render/Railway console
2. Run: `npx prisma db push`
3. Or add to build command: `npm install && npx prisma generate && npx prisma db push`

#### 6. Verification

**Test Sign-Up:**
1. Navigate to your hosted frontend URL
2. Click "Sign Up"
3. Enter name, email, and password
4. Submit the form
5. Verify user is created in database
6. Check database to verify password is hashed

**Test Sign-In:**
1. Navigate to your hosted frontend URL
2. Click "Login"
3. Enter email and password
4. Submit the form
5. Verify JWT token is received
6. Copy the token and verify on [jwt.io](https://jwt.io)
7. Verify token contains user ID in payload

### Environment Variables Summary

**Backend (.env):**
```env
DATABASE_URL=postgresql://user:password@host:5432/database
JWT_SECRET=your_super_secret_jwt_key_min_32_characters
JWT_EXPIRE=7d
NODE_ENV=production
PORT=5001
FRONTEND_URL=https://your-frontend-app.netlify.app
```

**Frontend (.env):**
```env
REACT_APP_API_URL=https://your-backend-app.onrender.com/api
```

### Deployment Checklist

- [ ] Database deployed and connection string obtained
- [ ] Backend deployed with all environment variables
- [ ] Frontend deployed with API URL configured
- [ ] CORS configured in backend for frontend URL
- [ ] Database migrations run successfully
- [ ] Sign-up functionality tested
- [ ] Sign-in functionality tested
- [ ] JWT token verified on jwt.io
- [ ] Password hashing verified in database
- [ ] All URLs updated in README.md

## Troubleshooting

### Backend won't start
- Check if database connection string is correct
- Verify `.env` file exists and has correct values
- Check if port 5001 is available
- Ensure Prisma Client is generated: `npx prisma generate`
- Check database migrations: `npx prisma db push`

### Frontend can't connect to backend
- Verify backend is running and accessible
- Check `REACT_APP_API_URL` in frontend environment variables
- Ensure CORS is enabled in backend and `FRONTEND_URL` is set
- Check browser console for CORS errors
- Verify backend health endpoint: `https://your-backend.onrender.com/health`

### Database connection issues
- Verify `DATABASE_URL` is correct
- Check if database is accessible from your backend service
- Ensure database migrations are run: `npx prisma db push`
- Check database logs for connection errors

### Deployment issues
- Verify all environment variables are set correctly
- Check build logs for errors
- Ensure Prisma Client is generated during build
- Verify database connection string format
- Check CORS configuration matches frontend URL

## Project Proposal

See [PROJECT_PROPOSAL.md](./PROJECT_PROPOSAL.md) for detailed project proposal, architecture, and implementation details.

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

ISC

## Author

Created with ❤️ for authentication with JWT

## Acknowledgments

- React team for the amazing framework
- Express.js for the robust backend framework
- Prisma for the excellent ORM
- JWT for secure authentication
- All contributors and open-source community

