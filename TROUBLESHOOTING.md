# Troubleshooting & FAQ

## 🔧 Problèmes Courants

### 1. Port 5000 déjà utilisé

**Erreur**: `EADDRINUSE: address already in use :::5000`

**Solution**:
```bash
# Windows - Trouver le process
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Mac/Linux
lsof -i :5000
kill -9 <PID>

# Ou changer le port dans server/.env
PORT=5001
```

### 2. Port 5173 déjà utilisé

**Erreur**: Port déjà occupé pour Vite

**Solution**:
```javascript
// client/vite.config.js
export default defineConfig({
  server: {
    port: 5174 // Changer le port
  }
})
```

### 3. Erreur CORS

**Erreur**: `Access to XMLHttpRequest blocked by CORS`

**Causes possibles**:
- Backend n'a pas reçu la requête
- Origin pas whitelistée

**Solution**:
```bash
# 1. Vérifier que le serveur Express tourne sur 5000
# 2. Vérifier que le client est sur 5173
# 3. Vérifier la config CORS dans server.js:

app.use(cors({
  origin: 'http://localhost:5173',  // ← URL exacte du client
  credentials: true
}));
```

### 4. Token invalide/expiré

**Erreur**: `Invalid or expired token`

**Solution**:
```javascript
// Le token a peut-être expiré, reconnecter
// ou implement token refresh:

POST /api/auth/refresh
// Returns new token
```

### 5. Redux state vide après refresh

**Problème**: Les données utilisateur disparaissent

**Solution**:
- C'est normal! useEffect de App.jsx appelle verifyToken()
- Le token est récupéré de localStorage
- Vérifier la console pour les erreurs

```javascript
useEffect(() => {
  if (token) {
    dispatch(verifyToken()); // ← Cela restaure l'état
  }
}, [token, dispatch]);
```

### 6. Tailwind CSS ne s'applique pas

**Problème**: Les classes Tailwind ne marchent pas

**Solution**:
```bash
# Vérifier le import dans main.jsx:
import './index.css' // ← Doit être importé

# Vérifier src/index.css:
@import "tailwindcss";
```

### 7. npm install échoue

**Erreur**: `npm ERR! code ERESOLVE`

**Solution**:
```bash
# Forcer la résolution
npm install --legacy-peer-deps

# Ou utiliser node 18+
node --version
```

### 8. Axios requête échoue

**Problème**: Les requêtes API retournent 404

**Solution**:
```javascript
// Vérifier que le serveur tourne:
curl http://localhost:5000/api/health

// Vérifier l'URL dans authSlice.js:
const API_URL = 'http://localhost:5000/api/auth'; // ← Correct?
```

### 9. Password ne hash pas

**Problème**: Les mots de passe sont sauvegardés en clair

**Solution**: C'est un bug!
```javascript
// Vérifier server/utils/jwt.js:
export const comparePassword = (password, hash) => {
  return bcrypt.compareSync(password, hash); // ← Utiliser compareSync
};
```

### 10. Login fonctionne mais pas logout

**Problème**: Après logout, reste sur dashboard

**Solution**:
```javascript
// Vérifier que logout update le state:
export const { logout } = authSlice.actions;

// Et que App.jsx le lit:
const { isAuthenticated } = useSelector(state => state.auth);
return isAuthenticated ? <Dashboard /> : <Auth />;
```

---

## ❓ FAQ

### Q: Où sont stockés les mots de passe?
**R**: En mémoire dans un array. Utilisez MongoDB/PostgreSQL en production.

### Q: Comment changer le secret JWT?
**R**: Éditer `server/.env`:
```env
JWT_SECRET=my_new_super_secret_key
```
⚠️ Tous les tokens existants deviendront invalides!

### Q: Comment mettre en cache les données utilisateur?
**R**: Redux Toolkit le fait déjà! Le user est dans le store.

### Q: Puis-je utiliser localStorage pour les tokens?
**R**: Oui pour dev, mais httpOnly cookies en production (plus sûr contre XSS).

### Q: Comment implémenter "Remember me"?
**R**: 
```javascript
// Garder le token plus longtemps
localStorage.setItem('rememberMe', 'true');
// Augmenter JWT_EXPIRE dans .env
```

### Q: Comment ajouter des rôles/permissions?
**R**:
```javascript
// Ajouter role au JWT payload:
export const generateToken = (user) => {
  return jwt.sign(
    { id: user.id, email: user.email, role: user.role },
    process.env.JWT_SECRET
  );
};

// Utiliser dans middleware:
export const requireRole = (role) => (req, res, next) => {
  if (req.user.role !== role) {
    return res.status(403).json({ message: 'Forbidden' });
  }
  next();
};
```

### Q: Comment réinitialiser un mot de passe?
**R**: Implémenter endpoint /api/auth/forgot-password avec email validation.

### Q: Est-ce que c'est sûr?
**R**: Pour dev/learning: OUI. Pour production: NON - ajouter HTTPS, vraie DB, validation, etc.

### Q: Puis-je utiliser cela pour un vrai app?
**R**: Comme base oui, mais:
1. Implémenter une vraie DB
2. Ajouter validation complète
3. Implémenter email verification
4. Ajouter 2FA
5. HTTPS obligatoire
6. Security headers
7. Rate limiting
8. Logging et monitoring

### Q: Comment déployer?
**R**: Voir [PRODUCTION.md](./PRODUCTION.md)

### Q: Besoin de database?
**R**: Non pour dev (utilise array en mémoire), OUI pour production.

### Q: Comment ajouter Google OAuth?
**R**: 
```bash
npm install @react-oauth/google
```
Puis créer endpoint /api/auth/google-login

### Q: Comment tester les routes protégées?
**R**:
```bash
# Récupérer un token
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","password":"password123"}'

# Utiliser le token
curl http://localhost:5000/api/auth/me \
  -H "Authorization: Bearer YOUR_TOKEN"
```

### Q: Mon app plante au refresh?
**R**: 
- Vérifier la console pour les erreurs
- Vérifier que le serveur tourne
- Vérifier que verifyToken() fonctionne

### Q: Comment déboguer Redux?
**R**:
```bash
npm install @redux-devtools/extension
```
Puis installer Redux DevTools extension pour Chrome/Firefox.

---

## 🚨 Erreurs Fréquentes

| Erreur | Cause | Solution |
|--------|-------|----------|
| 401 Unauthorized | Pas de token | Login d'abord |
| 403 Forbidden | Token expiré | Se reconnecter |
| 404 Not Found | Route inexistante | Vérifier l'URL |
| 500 Server Error | Bug backend | Vérifier les logs serveur |
| CORS Error | Origin mismatch | Vérifier cors config |
| Password mismatch | Mauvais password | Vérifier bcrypt |

## 📞 Contacter Support

- 🐛 Issues: GitHub issues
- 📚 Docs: Voir README.md, JWT_FLOW.md
- 🔒 Sécurité: Voir PRODUCTION.md
- 💡 Idées: Créer une discussion

---

**Besoin d'aide? Vérifier les logs du serveur et du navigateur!** 🔍
