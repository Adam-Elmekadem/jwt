# JWT Authentication System

Un système d'authentification complet basé sur JWT avec **React + Vite 7**, **Tailwind CSS 4**, **Redux Toolkit** et **Express.js**.

## 📋 Structure du Projet

```
jwt-auth/
├── server/                 # Backend Express.js
│   ├── routes/
│   │   └── auth.js        # Routes d'authentification
│   ├── middleware/
│   │   └── auth.js        # Middleware JWT
│   ├── utils/
│   │   └── jwt.js         # Utilitaires JWT
│   ├── server.js          # Serveur principal
│   ├── package.json
│   └── .env
│
└── client/                 # Frontend React + Vite
    ├── src/
    │   ├── store/
    │   │   ├── authSlice.js    # Redux Toolkit slice
    │   │   └── store.js         # Configuration Redux
    │   ├── components/
    │   │   ├── LoginForm.jsx
    │   │   └── RegisterForm.jsx
    │   ├── pages/
    │   │   ├── Auth.jsx         # Page de connexion
    │   │   └── Dashboard.jsx    # Page d'accueil
    │   ├── App.jsx
    │   ├── main.jsx
    │   └── index.css            # Tailwind CSS
    ├── index.html
    ├── vite.config.js
    └── package.json
```

## 🚀 Installation

### Prérequis
- Node.js 18+
- npm ou yarn

### 1. Cloner et installer le backend

```bash
cd server
npm install
```

### 2. Configurer les variables d'environnement (serveur)

Le fichier `.env` est déjà configuré avec des valeurs par défaut :
```env
PORT=5000
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
JWT_EXPIRE=7d
NODE_ENV=development
```

### 3. Cloner et installer le frontend

```bash
cd ../client
npm install
```

## 🎯 Démarrage

### Terminal 1 - Démarrer le serveur

```bash
cd server
npm start
# ou en mode développement avec hot reload
npm run dev
```

Le serveur démarre sur `http://localhost:5000`

### Terminal 2 - Démarrer le client

```bash
cd client
npm run dev
```

L'app s'ouvre automatiquement sur `http://localhost:5173`

## 📚 Fonctionnalités

### Backend Routes

#### 1. **POST /api/auth/register**
Créer un nouvel utilisateur
```json
{
  "email": "user@example.com",
  "password": "password123",
  "name": "John Doe"
}
```

#### 2. **POST /api/auth/login**
Se connecter avec email/password
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

#### 3. **GET /api/auth/me** (Protégé)
Récupérer l'utilisateur actuel
```
Headers: Authorization: Bearer <token>
```

#### 4. **POST /api/auth/verify** (Protégé)
Vérifier le token JWT
```
Headers: Authorization: Bearer <token>
```

### Frontend

**Page d'authentification** : Login/Register
- Formulaire de login avec email/password
- Formulaire d'inscription avec nom/email/password
- Gestion des erreurs en temps réel
- Chargement pendant les requêtes

**Dashboard** : Après connexion
- Affichage des informations de l'utilisateur
- Bouton de déconnexion
- Vérification automatique du token au rechargement

## 🔐 Fonctionnement JWT

1. **Login/Register** → Génération d'un token JWT
2. **Token sauvegardé** dans localStorage
3. **Token inclus** dans les headers Authorization de chaque requête protégée
4. **Vérification** du token côté serveur avec middleware `authenticateToken`
5. **Rechargement** de la page → Vérification automatique du token stocké

## 🔑 Comptes de démo

```
Email: user@example.com
Password: password123
---
Email: admin@example.com
Password: admin123
```

## 🛠️ Stack technologique

### Backend
- ✅ Express.js 4.18
- ✅ jsonwebtoken 9.1
- ✅ bcryptjs 2.4 (hashage des mots de passe)
- ✅ cors 2.8
- ✅ dotenv 16

### Frontend
- ✅ React 18.2
- ✅ Vite 7
- ✅ Redux Toolkit 1.9
- ✅ Tailwind CSS 4
- ✅ Axios 1.6

## 📝 Variables d'environnement

### Server (.env)
```env
PORT=5000                          # Port du serveur
JWT_SECRET=your_secret_key         # Clé secrète JWT
JWT_EXPIRE=7d                      # Expiration du token
NODE_ENV=development               # Environnement
```

## 🔄 Flux d'authentification

```
┌─────────────────────────────────────────────────────────┐
│                    UTILISATEUR                          │
└─────────────────────────────────────────────────────────┘
                           │
                           ↓
                   ┌───────────────┐
                   │ Login/Register│
                   └───────────────┘
                           │
                           ↓
        ┌──────────────────────────────────────┐
        │   Backend: Vérifier credentials      │
        │   - Hash password (bcryptjs)         │
        │   - Générer JWT token               │
        └──────────────────────────────────────┘
                           │
                           ↓
        ┌──────────────────────────────────────┐
        │   Frontend: Redux store               │
        │   - Sauvegarder token (localStorage) │
        │   - Sauvegarder user data           │
        │   - isAuthenticated = true          │
        └──────────────────────────────────────┘
                           │
                           ↓
                   ┌───────────────┐
                   │   Dashboard   │
                   │ (Protégé)     │
                   └───────────────┘
```

## 🧪 Tester l'authentification

### Avec cURL

```bash
# Login
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","password":"password123"}'

# Réponse:
# {
#   "message": "Login successful",
#   "token": "eyJhbGc...",
#   "user": {"id": 1, "email": "user@example.com", "name": "John Doe"}
# }

# Vérifier le token
curl -X POST http://localhost:5000/api/auth/verify \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

## 📦 Scripts disponibles

### Server
```bash
npm start    # Démarrer le serveur
npm run dev  # Développement avec hot reload
```

### Client
```bash
npm run dev      # Développement (Vite)
npm run build    # Build pour production
npm run preview  # Preview du build
```

## ⚙️ Configuration Tailwind CSS

Le fichier `src/index.css` utilise la nouvelle syntaxe Tailwind v4 :

```css
@import "tailwindcss";
```

Tous les utilitaires Tailwind sont disponibles par défaut.

## 🚀 Déploiement

### Build du frontend
```bash
cd client
npm run build
# Les fichiers sont dans le dossier 'dist'
```

### Déployer
- **Frontend** : Deployer le dossier `dist/` sur Vercel, Netlify, etc.
- **Backend** : Deployer sur Render, Railway, Heroku, etc.

## 🔒 Sécurité

⚠️ **IMPORTANT** : Ce projet est un exemple éducatif

Pour la production :
- ✅ Changer `JWT_SECRET` en une clé vraiment secrète
- ✅ Utiliser une vraie base de données (MongoDB, PostgreSQL, etc.)
- ✅ Ajouter HTTPS
- ✅ Utiliser des cookies httpOnly pour les tokens
- ✅ Implémenter la vérification d'email
- ✅ Ajouter le rate limiting
- ✅ Valider tous les inputs côté serveur

## 📝 License

MIT

## 👨‍💻 Support

Pour toute question ou problème, consultez la documentation de :
- [Express.js](https://expressjs.com/)
- [React](https://react.dev/)
- [Redux Toolkit](https://redux-toolkit.js.org/)
- [Tailwind CSS](https://tailwindcss.com/)
- [Vite](https://vitejs.dev/)

---

**Fait avec ❤️ en utilisant JWT, React et Express.js**
