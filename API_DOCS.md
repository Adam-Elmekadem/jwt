# API Documentation

## Base URL
```
http://localhost:5000/api
```

## Authentication
Toutes les routes protégées nécessitent un header:
```
Authorization: Bearer <jwt_token>
```

---

## Routes d'Authentification

### 1. Register - Créer un compte

```http
POST /auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123",
  "name": "John Doe"
}
```

**Réponse (201 Created)**
```json
{
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "name": "John Doe"
  }
}
```

**Erreurs**
- `400`: Champs manquants
- `409`: Email déjà utilisé

---

### 2. Login - Se connecter

```http
POST /auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123"
}
```

**Réponse (200 OK)**
```json
{
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "name": "John Doe"
  }
}
```

**Erreurs**
- `400`: Email ou password manquant
- `401`: Email ou password invalide

---

### 3. Get Current User (Protégé)

```http
GET /auth/me
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**Réponse (200 OK)**
```json
{
  "user": {
    "id": 1,
    "email": "user@example.com",
    "name": "John Doe"
  }
}
```

**Erreurs**
- `401`: Pas de token fourni
- `403`: Token invalide/expiré
- `404`: Utilisateur non trouvé

---

### 4. Verify Token (Protégé)

```http
POST /auth/verify
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**Réponse (200 OK)**
```json
{
  "message": "Token is valid",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "name": "John Doe"
  }
}
```

**Erreurs**
- `401`: Pas de token
- `403`: Token invalide/expiré

---

## Codes de statut HTTP

| Code | Signification | Cas d'usage |
|------|---------------|-----------|
| 200 | OK | Requête réussie |
| 201 | Created | Ressource créée (register) |
| 400 | Bad Request | Données invalides |
| 401 | Unauthorized | Pas de token / identifiants invalides |
| 403 | Forbidden | Token expiré ou invalide |
| 404 | Not Found | Ressource non trouvée |
| 409 | Conflict | Email déjà utilisé |
| 500 | Server Error | Erreur serveur |

---

## Headers Importants

### Request Headers
```
Authorization: Bearer <token>  // Pour les routes protégées
Content-Type: application/json
```

### Response Headers
```
Content-Type: application/json
```

---

## Exemples avec cURL

### Register
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "securepass123",
    "name": "John Doe"
  }'
```

### Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "securepass123"
  }'
```

### Récupérer le profil
```bash
curl -X GET http://localhost:5000/api/auth/me \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Vérifier le token
```bash
curl -X POST http://localhost:5000/api/auth/verify \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

---

## Exemples avec Axios (JavaScript)

### Register
```javascript
const axios = require('axios');

const response = await axios.post('http://localhost:5000/api/auth/register', {
  email: 'john@example.com',
  password: 'securepass123',
  name: 'John Doe'
});

console.log(response.data.token);
```

### Login
```javascript
const response = await axios.post('http://localhost:5000/api/auth/login', {
  email: 'john@example.com',
  password: 'securepass123'
});

const token = response.data.token;
localStorage.setItem('token', token);
```

### Utiliser un token dans une requête
```javascript
const token = localStorage.getItem('token');

const response = await axios.get('http://localhost:5000/api/auth/me', {
  headers: {
    'Authorization': `Bearer ${token}`
  }
});

console.log(response.data.user);
```

---

## Exemples avec Fetch API

### Login
```javascript
const response = await fetch('http://localhost:5000/api/auth/login', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    email: 'john@example.com',
    password: 'securepass123'
  })
});

const data = await response.json();
console.log(data.token);
```

### Récupérer le profil
```javascript
const token = localStorage.getItem('token');

const response = await fetch('http://localhost:5000/api/auth/me', {
  headers: {
    'Authorization': `Bearer ${token}`
  }
});

const data = await response.json();
console.log(data.user);
```

---

## Gestion des erreurs

### Réponse d'erreur
```json
{
  "message": "Invalid email or password"
}
```

### Code d'erreur complète
```javascript
try {
  const response = await axios.post('/api/auth/login', credentials);
  console.log('Success:', response.data);
} catch (error) {
  if (error.response) {
    // Réponse du serveur avec code d'erreur
    console.log('Error:', error.response.status, error.response.data.message);
  } else if (error.request) {
    // Pas de réponse du serveur
    console.log('No response received');
  } else {
    // Erreur de configuration
    console.log('Error:', error.message);
  }
}
```

---

## Structure du Token JWT

```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9
.
eyJpZCI6MSwibmFtZSI6IkpvaG4gRG9lIiwiaWF0IjoxNjg0Mjc1ODAwfQ
.
SflKxwRJSMeKKF2QT4fwpMeJf36POk6yJV_adQssw5c
```

Décodé:
```json
{
  "alg": "HS256",
  "typ": "JWT"
}
.
{
  "id": 1,
  "email": "user@example.com",
  "name": "John Doe",
  "iat": 1684275800,
  "exp": 1685043200
}
```

**Voir sur**: https://jwt.io/

---

## Limites et Considérations

### Authentification
- Les tokens expirent après **7 jours** (configurable)
- Les mots de passe sont hashés avec **bcryptjs (10 salts)**
- Pas de refresh token implémenté

### Requêtes
- Pas de rate limiting
- Pas de pagination
- Pas de filtrage/recherche

### Sécurité
- ⚠️ **Dev only** - Ne pas utiliser en production
- ⚠️ Tokens en localStorage (vulnérable à XSS)
- ⚠️ Mots de passe en mémoire

---

## Voir aussi

- [JWT_FLOW.md](./JWT_FLOW.md) - Diagrammes du flux
- [REDUX_GUIDE.md](./REDUX_GUIDE.md) - Guide Redux Frontend
- [PRODUCTION.md](./PRODUCTION.md) - Configuration production
- [TROUBLESHOOTING.md](./TROUBLESHOOTING.md) - Dépannage

---

**API complète et prête pour tester!** 🚀
