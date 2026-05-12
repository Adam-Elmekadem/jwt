# JWT Authentication Flow

## 📊 Diagramme du flux d'authentification

```
FRONTEND (React + Redux)              BACKEND (Express.js)
        │                                     │
        │                                     │
        ├─────1. User submits login────────→ │
        │     (email, password)               │
        │                                     │
        │                  ┌──────────────────┤
        │                  │ 2. Find user     │
        │                  │ 3. Check password│
        │                  │ 4. Hash with bcryptjs
        │                  └──────────────────┤
        │                                     │
        │                  ┌──────────────────┤
        │                  │ 5. Create JWT    │
        │ ←────6. Send token─────────────────┤
        │       + user data                   │
        │                                     │
        ├─7. Save to Redux store              │
        ├─8. Save to localStorage             │
        │                                     │
        ├─────9. Add to Authorization────────→│
        │       Headers: "Bearer <token>"     │
        │                                     │
        │                  ┌──────────────────┤
        │                  │ 10. Verify JWT   │
        │                  │ 11. Check secret │
        │                  │ 12. Check expiry │
        │                  └──────────────────┤
        │                                     │
        │ ←────13. Return protected data──────┤
        │                                     │
        ├─14. Render Dashboard                │
        │     (User is authenticated)         │
        │                                     │
```

## 🔐 Token JWT Structure

```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9
.
eyJpZCI6MSwiaWQiOiJ1c2VyQGV4YW1wbGUuY29tIiwibmFtZSI6IkpvaG4gRG9lIiwiaWF0IjoxNjg0Mjc1ODAwLCJleHAiOjE2ODUwNDMyMDB9
.
SflKxwRJSMeKKF2QT4fwpMeJf36POk6yJV_adQssw5c

┌─────────────┬─────────────────────────────────┬────────────┐
│   HEADER    │           PAYLOAD              │  SIGNATURE │
├─────────────┼─────────────────────────────────┼────────────┤
│ {           │ {                               │ HMACSHA256 │
│  "alg":     │  "id": 1,                       │ (          │
│  "typ":     │  "email": "user@example.com",   │  base64... │
│  "HS256"    │  "name": "John Doe",            │ )          │
│ }           │  "iat": 1684275800,             │            │
│             │  "exp": 1685043200              │            │
│             │ }                               │            │
└─────────────┴─────────────────────────────────┴────────────┘
```

## 🔄 Redux Store State

```javascript
{
  auth: {
    user: {
      id: 1,
      email: "user@example.com",
      name: "John Doe"
    },
    token: "eyJhbGciOi...", // JWT token
    isAuthenticated: true,
    isLoading: false,
    error: null
  }
}
```

## 🛡️ Middleware d'authentification

```javascript
// Backend: authenticateToken middleware

1. Extraire le token du header: "Bearer <token>"
2. Vérifier si le token existe
3. Décoder et vérifier la signature avec JWT_SECRET
4. Vérifier l'expiration du token
5. Ajouter user data à req.user
6. Appeler next() pour continuer
```

## 📱 Lifecycle Frontend

```
1. App.jsx montée
   └─ useEffect: Vérifier si token en localStorage
      └─ Si oui: dispatch(verifyToken())
         └─ Appel /api/auth/verify
            └─ Si valid: user connecté → Dashboard
            └─ Si invalid: supprimer token, logout

2. User clicks Login
   └─ LoginForm.jsx
      └─ dispatch(loginUser({email, password}))
         └─ Appel /api/auth/login
            └─ Si success: token reçu
               └─ Redux store mis à jour
               └─ Token sauvegardé en localStorage
               └─ Redirection Dashboard
            └─ Si error: afficher message d'erreur

3. User clicks Logout
   └─ dispatch(logout())
      └─ Redux: isAuthenticated = false, user = null
      └─ localStorage: token supprimé
      └─ Retour à la page Login
```

## 🔑 Clés importantes

### JWT_SECRET
- Utilisée pour signer et vérifier les tokens
- **DOIT** rester secrète
- À changer en production
- Longue et complexe

### Token Expiration
- Par défaut: 7 jours
- Configurable dans .env (JWT_EXPIRE)
- Format: "7d", "24h", "1w", etc.

### Sécurité

✅ Mots de passe: hashés avec bcryptjs (10 salts)
✅ Tokens: signés avec HMAC-SHA256
✅ localStorage: susceptible au XSS
✅ httpOnly cookies: meilleur en production
✅ HTTPS: obligatoire en production

## 📚 Ressources

- [JWT.io](https://jwt.io/) - Comprendre les JWTs
- [jsonwebtoken npm](https://www.npmjs.com/package/jsonwebtoken)
- [bcryptjs npm](https://www.npmjs.com/package/bcryptjs)
- [Redux Toolkit](https://redux-toolkit.js.org/)

