# 🎯 Quick Reference Card

## Essential Commands

```bash
# Installation
npm run install:all

# Development
npm run dev              # Both servers
npm run server:dev       # Backend only (port 5000)
npm run client:dev       # Frontend only (port 5173)

# Production
npm run client:build     # Build for production
npm run client:preview   # Preview production build
```

---

## Demo Credentials

```
Username: user@example.com
Password: password123

OR

Username: admin@example.com
Password: admin123
```

---

## API Endpoints

```
POST   /api/auth/register   # Create account
POST   /api/auth/login      # Login
GET    /api/auth/me         # Get profile (protected)
POST   /api/auth/verify     # Verify token (protected)
GET    /api/health          # Server health check
```

---

## URLs

```
Frontend:  http://localhost:5173
Backend:   http://localhost:5000
API:       http://localhost:5000/api/auth
```

---

## Key Files

### Backend
- `server/server.js` - Main server
- `server/routes/auth.js` - Authentication routes
- `server/utils/jwt.js` - JWT functions
- `server/.env` - Environment variables

### Frontend
- `client/src/App.jsx` - Main component
- `client/src/store/authSlice.js` - Redux auth
- `client/src/pages/Auth.jsx` - Login page
- `client/src/pages/Dashboard.jsx` - Protected page

---

## Redux State Shape

```javascript
{
  auth: {
    user: { id, email, name },
    token: "JWT_STRING",
    isAuthenticated: boolean,
    isLoading: boolean,
    error: null | "error message"
  }
}
```

---

## JWT Token Flow

```
1. User enters credentials
2. POST /api/auth/login
3. Backend validates & creates JWT
4. Frontend stores in localStorage
5. Add to Authorization header
6. Backend verifies JWT
7. Access protected resources
```

---

## Environment Variables

### Backend (.env)
```env
PORT=5000
JWT_SECRET=your_secret_key
JWT_EXPIRE=7d
NODE_ENV=development
```

### Frontend (optional)
```env
VITE_API_URL=http://localhost:5000
VITE_ENV=development
```

---

## Redux Thunks

```javascript
// Usage
dispatch(loginUser({ email, password }))
dispatch(registerUser({ email, password, name }))
dispatch(verifyToken())
dispatch(logout())
```

---

## Component Map

```
App.jsx
├─ Auth.jsx (not authenticated)
│  ├─ LoginForm.jsx
│  └─ RegisterForm.jsx
│
└─ Dashboard.jsx (authenticated)
   └─ Shows user profile
```

---

## Error Codes

| Code | Meaning |
|------|---------|
| 200 | Success |
| 201 | Created |
| 400 | Bad request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not found |
| 409 | Conflict |
| 500 | Server error |

---

## Common Issues

```
CORS Error?
  → Check origin in server.js

Port already in use?
  → Change PORT in .env (server)
  → Change port in vite.config.js (client)

Token invalid?
  → User needs to login again
  → Check JWT_SECRET matches

Module not found?
  → Run: npm install

npm install fails?
  → Try: npm install --legacy-peer-deps
```

---

## Folder Structure

```
jwt-auth/
├── client/
│   ├── src/
│   │   ├── store/      (Redux)
│   │   ├── pages/      (Routes)
│   │   ├── components/ (UI)
│   │   ├── App.jsx
│   │   └── main.jsx
│   └── index.html
│
├── server/
│   ├── routes/         (API routes)
│   ├── middleware/     (JWT auth)
│   ├── utils/          (Helpers)
│   └── server.js
│
└── Documentation/
    ├── README.md       (Start here!)
    ├── QUICKSTART.md
    ├── API_DOCS.md
    ├── JWT_FLOW.md
    ├── REDUX_GUIDE.md
    └── ...
```

---

## Development Tips

1. **Redux DevTools** - Install chrome extension
2. **Postman** - Test API endpoints
3. **VS Code** - Use Tailwind extension
4. **DevTools** - Check console for errors
5. **Network tab** - Debug API calls

---

## File Sizes (Approximate)

```
Backend:
  server.js      170 lines
  auth.js        115 lines
  jwt.js          45 lines

Frontend:
  App.jsx         35 lines
  authSlice.js    95 lines
  Auth.jsx        60 lines
  Dashboard.jsx   45 lines
  Forms:          115 lines
```

---

## Dependencies

### Backend
```json
{
  "express": "^4.18.2",
  "jsonwebtoken": "^9.1.2",
  "bcryptjs": "^2.4.3",
  "cors": "^2.8.5",
  "dotenv": "^16.3.1"
}
```

### Frontend
```json
{
  "react": "^18.2.0",
  "vite": "^7.0.2",
  "@reduxjs/toolkit": "^1.9.7",
  "react-redux": "^8.1.3",
  "axios": "^1.6.2",
  "tailwindcss": "^4.0.0"
}
```

---

## Testing with cURL

```bash
# Health check
curl http://localhost:5000/api/health

# Login
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","password":"password123"}'

# Get profile (replace TOKEN)
curl http://localhost:5000/api/auth/me \
  -H "Authorization: Bearer TOKEN"
```

---

## Debug Checklist

- [ ] Node.js 18+ installed
- [ ] npm installed
- [ ] `npm run install:all` ran
- [ ] `.env` file exists
- [ ] Ports 5000/5173 available
- [ ] `npm run dev` starts
- [ ] No console errors
- [ ] Can login with demo credentials
- [ ] Dashboard shows user info
- [ ] Can logout

---

## Resources

- [React Docs](https://react.dev/)
- [Redux Toolkit](https://redux-toolkit.js.org/)
- [Tailwind CSS](https://tailwindcss.com/)
- [Vite](https://vitejs.dev/)
- [Express](https://expressjs.com/)
- [JWT](https://jwt.io/)

---

## Documentation

| File | Purpose |
|------|---------|
| README.md | Full overview |
| QUICKSTART.md | 5-minute setup |
| JWT_FLOW.md | Understanding JWT |
| API_DOCS.md | API reference |
| REDUX_GUIDE.md | Redux details |
| PRODUCTION.md | Deploy guide |
| TROUBLESHOOTING.md | Problem solving |
| ENVIRONMENT.md | Setup guide |

---

## Next Steps

1. ✅ Run `npm run dev`
2. ✅ Login with demo account
3. ✅ Read QUICKSTART.md
4. ✅ Read JWT_FLOW.md
5. ✅ Modify the code
6. ✅ Read PRODUCTION.md
7. ✅ Deploy!

---

**Print this and keep it handy!** 📋
