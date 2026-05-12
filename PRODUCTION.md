# Configuration pour la Production

## 🚀 Checklist Déploiement

### Backend (Express.js)

#### Sécurité
- [ ] Changer JWT_SECRET en une longue clé aléatoire
- [ ] Activer HTTPS/TLS
- [ ] Configurer CORS correctement (domaine production)
- [ ] Ajouter helmet.js pour les headers de sécurité
- [ ] Implémenter rate limiting
- [ ] Ajouter validation et sanitization des inputs

#### Base de données
- [ ] Migrer de l'array en mémoire à une vraie DB
- [ ] Options: MongoDB, PostgreSQL, MySQL, Supabase
- [ ] Ajouter migrations
- [ ] Configurer les backups

#### Performance
- [ ] Ajouter cache (Redis)
- [ ] Compresser les réponses (gzip)
- [ ] Ajouter logging
- [ ] Monitorer les performances

### Frontend (React)

#### Optimisation
- [ ] Vérifier le build: `npm run build`
- [ ] Analyser la taille des bundles
- [ ] Lazy load les routes
- [ ] Optimiser les images

#### Sécurité
- [ ] Utiliser httpOnly cookies au lieu de localStorage
- [ ] Implémenter CSP (Content Security Policy)
- [ ] HTTPS obligatoire
- [ ] Valider tous les inputs

## 📋 Exemple: Intégration MongoDB

### 1. Installation
```bash
npm install mongoose
```

### 2. Connection
```javascript
// server/utils/db.js
import mongoose from 'mongoose';

export const connectDB = async () => {
  try {
    await mongoose.connect(process.env.MONGODB_URI);
    console.log('MongoDB connected');
  } catch (error) {
    console.error('MongoDB connection failed:', error);
  }
};
```

### 3. User Schema
```javascript
// server/models/User.js
import mongoose from 'mongoose';

const userSchema = new mongoose.Schema({
  email: { type: String, unique: true, required: true },
  password: { type: String, required: true },
  name: { type: String, required: true },
  createdAt: { type: Date, default: Date.now }
});

export const User = mongoose.model('User', userSchema);
```

### 4. Update routes
```javascript
// Remplacer l'array users par:
const user = await User.findOne({ email });
```

## 🔒 Sécurité Avancée

### 1. Helmet.js
```bash
npm install helmet
```

```javascript
import helmet from 'helmet';
app.use(helmet());
```

### 2. Rate Limiting
```bash
npm install express-rate-limit
```

```javascript
import rateLimit from 'express-rate-limit';

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100 // limit each IP to 100 requests per windowMs
});

app.use('/api/', limiter);
```

### 3. Input Validation
```bash
npm install joi
```

```javascript
import Joi from 'joi';

const loginSchema = Joi.object({
  email: Joi.string().email().required(),
  password: Joi.string().min(6).required()
});

const { error, value } = loginSchema.validate(req.body);
if (error) return res.status(400).json({ error: error.details });
```

### 4. CORS Strict
```javascript
app.use(cors({
  origin: process.env.FRONTEND_URL,
  credentials: true,
  methods: ['GET', 'POST'],
  allowedHeaders: ['Content-Type', 'Authorization']
}));
```

## 🌐 Variables d'environnement Production

### Backend
```env
PORT=3000
NODE_ENV=production
JWT_SECRET=very_long_random_secret_key_here
JWT_EXPIRE=7d
MONGODB_URI=mongodb+srv://user:pass@cluster.mongodb.net/dbname
FRONTEND_URL=https://yourfrontend.com
CORS_ORIGIN=https://yourfrontend.com
```

### Frontend
```env
VITE_API_URL=https://yourapi.com/api
VITE_ENV=production
```

## 📊 Services de Déploiement Recommandés

### Frontend
- **Vercel** - Conçu pour Next.js/React
- **Netlify** - Simple et puissant
- **GitHub Pages** - Gratuit pour les projets open source
- **Cloudflare Pages** - Rapide et sécurisé

### Backend
- **Render** - Gratuit tier, easy deploy
- **Railway** - Alternative à Heroku
- **AWS EC2** - Plus de contrôle
- **DigitalOcean** - VPS abordable
- **Vercel** - API Routes (Next.js)

### Base de données
- **MongoDB Atlas** - Cloud gratuit
- **Supabase** - PostgreSQL + Auth + RLS
- **Neon** - PostgreSQL serverless
- **PlanetScale** - MySQL serverless

## 🔑 Générateur de JWT Secret

```bash
# Linux/Mac
openssl rand -base64 32

# PowerShell Windows
[Convert]::ToBase64String((1..32 | ForEach-Object { Get-Random -Maximum 256 })) | Out-String
```

## 📝 Logging en Production

```bash
npm install winston
```

```javascript
import winston from 'winston';

const logger = winston.createLogger({
  level: 'info',
  format: winston.format.json(),
  transports: [
    new winston.transports.File({ filename: 'error.log', level: 'error' }),
    new winston.transports.File({ filename: 'combined.log' })
  ]
});

logger.info('Application started');
```

## 🧪 Tests

```bash
# Backend tests
npm install jest supertest

# Frontend tests
npm install vitest @testing-library/react
```

## 📈 Monitoring

- **Sentry** - Error tracking
- **Datadog** - Full monitoring
- **New Relic** - Performance monitoring
- **LogRocket** - Frontend session replay

## 🆘 Troubleshooting

### Token expired
```javascript
// Implémenter token refresh
POST /api/auth/refresh
// Returns new token
```

### CORS errors
- Vérifier CORS origin en backend
- Vérifier les headers Authorization
- Utiliser credentials: true si nécessaire

### Database connection fails
- Vérifier CONNECTION_STRING
- Vérifier les credentials
- Vérifier les whitelist d'IP (MongoDB Atlas)

---

Pour la production, changer à une vraie DB et implémenter les sécurités 🔐
