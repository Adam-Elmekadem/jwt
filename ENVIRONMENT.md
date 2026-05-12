# Environment Setup Guide

## ✅ Prérequis

### Obligatoire
- **Node.js 18+** - [Télécharger](https://nodejs.org/)
- **npm 8+** - Installé avec Node.js
- **Git** (optionnel) - [Télécharger](https://git-scm.com/)

### Recommandé
- **VS Code** - [Télécharger](https://code.visualstudio.com/)
- **Postman** - Tester les APIs ([Télécharger](https://www.postman.com/))
- **Git GUI** - Pour gérer les versions

---

## 🔧 Installation Node.js

### Windows
1. Aller sur https://nodejs.org/
2. Télécharger la version LTS
3. Exécuter l'installateur
4. Suivre les instructions
5. Redémarrer l'ordinateur

### Mac
```bash
# Avec Homebrew (recommandé)
brew install node

# Ou télécharger depuis nodejs.org
```

### Linux (Ubuntu/Debian)
```bash
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs
```

### Vérifier l'installation
```bash
node -v    # Should be 18.x or higher
npm -v     # Should be 8.x or higher
```

---

## 🎨 Éditeur de Code Recommandé

### VS Code Setup

#### Extensions utiles
```
1. ES7+ React/Redux/React-Native snippets (dsznajder.es7-react-js-snippets)
2. Tailwind CSS IntelliSense (bradlc.vscode-tailwindcss)
3. Prettier - Code formatter (esbenp.prettier-vscode)
4. ESLint (dbaeumer.vscode-eslint)
5. Thunder Client (rangav.vscode-thunder-client)
6. Redux DevTools (jswanljung.redux-devtools)
```

#### Installation des extensions
```bash
code --install-extension dsznajder.es7-react-js-snippets
code --install-extension bradlc.vscode-tailwindcss
code --install-extension esbenp.prettier-vscode
code --install-extension dbaeumer.vscode-eslint
code --install-extension jswanljung.redux-devtools
```

#### Configuration VS Code (.vscode/settings.json)
```json
{
  "editor.formatOnSave": true,
  "editor.defaultFormatter": "esbenp.prettier-vscode",
  "[javascript]": {
    "editor.defaultFormatter": "esbenp.prettier-vscode"
  },
  "tailwindCSS.experimental.classRegex": [
    ["clsx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)"]
  ]
}
```

---

## 🚀 Configuration du Projet

### Option 1: Installation Automatique

#### Windows
```bash
install.bat
```

#### Mac/Linux
```bash
chmod +x install.sh
./install.sh
```

### Option 2: Installation Manuelle

```bash
# Frontend
cd client
npm install

# Backend
cd ../server
npm install
```

---

## 🌍 Ports et URLs

### Development
```
Frontend : http://localhost:5173
Backend  : http://localhost:5000
API      : http://localhost:5000/api
```

### Vérifier la disponibilité des ports

#### Windows
```powershell
netstat -ano | findstr :5000
netstat -ano | findstr :5173
```

#### Mac/Linux
```bash
lsof -i :5000
lsof -i :5173
```

#### Si un port est occupé
```bash
# Trouver le process
ps aux | grep node

# Terminer le process
kill -9 <PID>
```

---

## 🔐 Clés d'environnement

### Backend (.env)
```env
PORT=5000
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
JWT_EXPIRE=7d
NODE_ENV=development
```

### Frontend (optionnel)
Pour des variables d'environnement, créer `client/.env`:
```env
VITE_API_URL=http://localhost:5000
VITE_ENV=development
```

### ⚠️ Notes Sécurité
- **Ne pas** commiter `.env` avec des secrets
- **Ne pas** partager `JWT_SECRET`
- Utiliser `.env.example` comme template

---

## 🧪 Vérifier l'Installation

### 1. Vérifier Node/npm
```bash
node -v
npm -v
```

### 2. Vérifier le Backend
```bash
cd server
npm start
# Should print: 🚀 Server running on http://localhost:5000
```

### 3. Vérifier le Frontend
```bash
cd client
npm run dev
# Should open http://localhost:5173
```

### 4. Vérifier la connexion
```bash
curl http://localhost:5000/api/health
# Should return: {"message":"Server is running"}
```

---

## 📦 Dépendances Principales

### Backend
```
express: 4.18.2          # Framework web
jsonwebtoken: 9.1.2      # JWT generation/verification
bcryptjs: 2.4.3          # Password hashing
cors: 2.8.5              # Cross-origin requests
dotenv: 16.3.1           # Environment variables
```

### Frontend
```
react: 18.2.0            # UI library
vite: 7.0.2              # Build tool
@reduxjs/toolkit: 1.9.7  # State management
tailwindcss: 4.0.0       # Styling
axios: 1.6.2             # HTTP client
```

---

## 🔄 Workflow de Développement

### Commandes Utiles

```bash
# Démarrer les deux serveurs
npm run dev

# Démarrer seulement le backend
npm run server:dev

# Démarrer seulement le frontend
npm run client:dev

# Build pour production (frontend)
npm run client:build

# Vérifier les erreurs
npm run lint
```

### Git Workflow (si applicable)
```bash
# Cloner le repo
git clone <repository-url>
cd jwt-auth

# Créer une branche
git checkout -b feature/mon-feature

# Commiter les changements
git add .
git commit -m "feat: description du changement"

# Pousser vers le serveur
git push origin feature/mon-feature
```

---

## 🐛 Dépannage Environnement

### Node modules corrompus
```bash
rm -rf node_modules package-lock.json
npm install
```

### Port déjà utilisé
```bash
# Changer le port dans .env (server)
PORT=5001

# Ou dans vite.config.js (client)
server: { port: 5174 }
```

### Permission denied (Linux/Mac)
```bash
chmod +x install.sh
./install.sh
```

### npm install échoue
```bash
npm install --legacy-peer-deps
npm cache clean --force
npm install
```

---

## 🌐 Services Optionnels

### Thunder Client (Tester les API)
1. Installer l'extension dans VS Code
2. Cliquer sur l'icône Thunder
3. Créer une nouvelle requête
4. Tester les endpoints

### Postman (Alternative)
1. Télécharger depuis postman.com
2. Créer une collection
3. Importer les requêtes
4. Tester les endpoints

### MongoDB Atlas (Base de données)
1. Créer un compte sur mongodb.com
2. Créer un cluster
3. Obtenir la connection string
4. Ajouter à `.env`: `MONGODB_URI=...`

---

## 🚀 Installation Docker (Optionnel)

### Dockerfile (Backend)
```dockerfile
FROM node:18-alpine

WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .

EXPOSE 5000
CMD ["npm", "start"]
```

### Docker Compose
```yaml
version: '3'
services:
  backend:
    build: ./server
    ports:
      - "5000:5000"
    env_file:
      - server/.env
  
  frontend:
    build: ./client
    ports:
      - "5173:5173"
```

### Build et Run
```bash
docker-compose up
```

---

## 📊 Vérification des Ports

| Port  | Service | URL |
|-------|---------|-----|
| 5000  | Backend | http://localhost:5000 |
| 5173  | Frontend | http://localhost:5173 |
| 3000  | (Alternative backend) | - |
| 5174  | (Alternative frontend) | - |

---

## 🆘 Besoin d'aide?

1. **Installation** → Vérifier Node.js 18+
2. **Ports** → Vérifier avec netstat/lsof
3. **npm install** → Essayer `npm cache clean --force`
4. **Erreurs** → Vérifier les logs serveur
5. **Plus** → Voir [TROUBLESHOOTING.md](./TROUBLESHOOTING.md)

---

## ✅ Checklist Final Setup

- [ ] Node.js 18+ installé
- [ ] npm 8+ installé
- [ ] Projet cloné/décompressé
- [ ] `npm run install:all` exécuté
- [ ] `.env` configuré (backend)
- [ ] Ports 5000 et 5173 disponibles
- [ ] `npm run dev` démarre sans erreurs
- [ ] Frontend s'ouvre automatiquement
- [ ] Login fonctionne
- [ ] Dashboard affiche l'utilisateur

---

**Prêt à commencer? Lancez `npm run dev`!** 🚀
