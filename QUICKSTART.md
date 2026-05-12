# 🚀 Quick Start Guide

## Installation rapide

### 1. Installation des dépendances

```bash
# Depuis la racine du projet
npm run install:all
```

Cela va installer les dépendances du serveur ET du client automatiquement.

### 2. Démarrage en développement

```bash
# Option A: Démarrer les deux serveurs en parallèle (recommandé)
npm run dev

# Option B: Démarrer manuellement dans 2 terminaux

# Terminal 1 - Backend
npm run server:dev

# Terminal 2 - Frontend
npm run client:dev
```

### 3. Ouvrir l'application

L'application s'ouvre automatiquement sur `http://localhost:5173`

## 🧪 Test rapide

### Utiliser les identifiants de démo:
- **Email**: user@example.com
- **Password**: password123

Cliquez sur "Login" et vous serez redirigé au Dashboard!

## 📁 Structure du projet

```
jwt-auth/
├── server/          → Backend Express (port 5000)
├── client/          → Frontend React (port 5173)
└── README.md        → Documentation complète
```

## 🔍 Endpoinsts API

| Méthode | Route | Description |
|---------|-------|-------------|
| POST | /api/auth/register | Créer un compte |
| POST | /api/auth/login | Se connecter |
| GET | /api/auth/me | Profil utilisateur (protégé) |
| POST | /api/auth/verify | Vérifier token (protégé) |

## 💡 Caractéristiques

✅ Authentification JWT complète
✅ React + Vite 7 (HMR ultra-rapide)
✅ Redux Toolkit pour l'état
✅ Tailwind CSS 4 (nouvelle syntaxe)
✅ Formulaires de login/register
✅ Gestion des erreurs
✅ Tokens persistants avec localStorage
✅ Code prêt pour la production

## ⚠️ Notes importantes

- Les mots de passe sont hashés avec bcryptjs
- Les tokens expirent après 7 jours
- La base de données utilise un tableau en mémoire (utiliser une vraie DB en production)
- Le CORS est configuré pour localhost:5173

Consultez [README.md](./README.md) pour plus de détails! 📖
