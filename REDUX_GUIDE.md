# Redux Toolkit - Guide Complet

## 📚 Structure Redux

### Fichiers importants

```
client/src/
├── store/
│   ├── store.js          ← Configuration du store
│   └── authSlice.js      ← État d'authentification
├── App.jsx               ← Utilise Redux
└── main.jsx              ← Enveloppe Provider
```

## 🏗️ Anatomie d'un Slice Redux

### 1. authSlice.js - Détails

```javascript
import { createSlice, createAsyncThunk } from '@reduxjs/toolkit';

// ========== ASYNC THUNKS ==========
// Ces fonctions font des appels API et retournent des données
export const loginUser = createAsyncThunk(
  'auth/loginUser',  // Action type
  async (credentials, { rejectWithValue }) => {
    try {
      const response = await axios.post(`${API_URL}/login`, credentials);
      localStorage.setItem('token', response.data.token);
      return response.data; // ← Dispatch fulfilled action
    } catch (error) {
      return rejectWithValue(error.response?.data?.message);
      // ← Dispatch rejected action
    }
  }
);

// ========== SLICE ==========
const authSlice = createSlice({
  name: 'auth',
  initialState: {
    user: null,
    token: null,
    isLoading: false,
    error: null,
    isAuthenticated: false
  },
  
  // Synchronous reducers
  reducers: {
    logout: (state) => {
      state.user = null;
      state.token = null;
      state.isAuthenticated = false;
      localStorage.removeItem('token');
    }
  },
  
  // Async actions handlers
  extraReducers: (builder) => {
    builder
      .addCase(loginUser.pending, (state) => {
        state.isLoading = true;  // Show loading
        state.error = null;
      })
      .addCase(loginUser.fulfilled, (state, action) => {
        state.isLoading = false;
        state.user = action.payload.user;
        state.token = action.payload.token;
        state.isAuthenticated = true;
      })
      .addCase(loginUser.rejected, (state, action) => {
        state.isLoading = false;
        state.error = action.payload;  // Show error
      });
  }
});

export const { logout } = authSlice.actions;
export default authSlice.reducer;
```

## 🔄 Flux Redux

```
┌─────────────────────────────────────────────────┐
│ React Component                                 │
│ (LoginForm.jsx)                                 │
└──────────────────┬──────────────────────────────┘
                   │ 1. User clicks login
                   │ 2. dispatch(loginUser(credentials))
                   ↓
┌─────────────────────────────────────────────────┐
│ Redux Thunk (authSlice.js)                      │
│ - API call (axios)                              │
│ - Catch errors                                  │
└──────────────────┬──────────────────────────────┘
                   │ 3. API Response
                   ├─ Success: dispatch fulfilled
                   └─ Error: dispatch rejected
                   ↓
┌─────────────────────────────────────────────────┐
│ Extra Reducers                                  │
│ - Update state                                  │
│ - Set isLoading, error, user, etc.              │
└──────────────────┬──────────────────────────────┘
                   │ 4. State Updated
                   ↓
┌─────────────────────────────────────────────────┐
│ React Component (useSelector re-render)         │
│ Show user data or error message                 │
└─────────────────────────────────────────────────┘
```

## 💾 store.js - Configuration

```javascript
import { configureStore } from '@reduxjs/toolkit';
import authReducer from './authSlice';

export const store = configureStore({
  reducer: {
    auth: authReducer  // state.auth.user, state.auth.token, etc.
  }
});
```

## 🎯 Utilisation dans les Composants

### useSelector - Lire l'état

```javascript
import { useSelector } from 'react-redux';

function MyComponent() {
  // Récupérer l'état complet de auth
  const { user, isAuthenticated, isLoading, error } = useSelector(state => state.auth);
  
  // Utiliser dans le JSX
  return (
    <div>
      {isLoading && <p>Chargement...</p>}
      {error && <p>{error}</p>}
      {user && <p>Bienvenue {user.name}!</p>}
    </div>
  );
}
```

### useDispatch - Modifier l'état

```javascript
import { useDispatch } from 'react-redux';
import { loginUser, logout } from '../store/authSlice';

function LoginForm() {
  const dispatch = useDispatch();
  
  const handleLogin = (email, password) => {
    // Dispatcher l'action async
    dispatch(loginUser({ email, password }));
  };
  
  const handleLogout = () => {
    // Dispatcher une action synchrone
    dispatch(logout());
  };
  
  return (
    <div>
      <button onClick={() => handleLogin('email', 'pwd')}>Login</button>
      <button onClick={handleLogout}>Logout</button>
    </div>
  );
}
```

## 🔐 État d'authentification

### State Shape

```javascript
{
  auth: {
    // Utilisateur connecté
    user: {
      id: 1,
      email: "user@example.com",
      name: "John Doe"
    },
    
    // Token JWT
    token: "eyJhbGciOi...",
    
    // État de l'API
    isLoading: false,     // Pendant une requête
    error: null,          // Message d'erreur
    isAuthenticated: true // Connecté ou pas
  }
}
```

## 🔄 Thunks Expliqués

### Anatomy of a Thunk

```javascript
export const loginUser = createAsyncThunk(
  'auth/loginUser',  // Namespace/action name
  async (payload, thunkAPI) => {
    // payload = what you pass to dispatch(loginUser(payload))
    // thunkAPI = { dispatch, getState, rejectWithValue, ... }
    
    try {
      // API call
      const response = await axios.post('/api/auth/login', payload);
      return response.data;  // ← Goes to fulfilled case
    } catch (error) {
      // Error handling
      return rejectWithValue(error.response.data.message);
      // ← Goes to rejected case
    }
  }
);
```

### Thunk States

```javascript
loginUser.pending    // Avant la requête (loading = true)
loginUser.fulfilled  // Requête réussie
loginUser.rejected   // Requête échouée
```

## 🎨 Patterns Courants

### 1. Vérifier l'authentification

```javascript
function App() {
  const dispatch = useDispatch();
  const { isAuthenticated, token } = useSelector(state => state.auth);
  
  useEffect(() => {
    if (token) {
      dispatch(verifyToken());
    }
  }, []);
  
  return isAuthenticated ? <Dashboard /> : <Login />;
}
```

### 2. Afficher les erreurs

```javascript
function LoginForm() {
  const { error, isLoading } = useSelector(state => state.auth);
  const dispatch = useDispatch();
  
  const handleSubmit = (e) => {
    e.preventDefault();
    // Redux handle async and errors
    dispatch(loginUser(formData));
  };
  
  return (
    <form onSubmit={handleSubmit}>
      {error && <div className="error">{error}</div>}
      {isLoading && <div>Loading...</div>}
      <button disabled={isLoading}>Login</button>
    </form>
  );
}
```

### 3. Accéder au user

```javascript
function Dashboard() {
  const { user } = useSelector(state => state.auth);
  
  return <h1>Welcome {user?.name}!</h1>;
}
```

### 4. Logout

```javascript
function Navbar() {
  const dispatch = useDispatch();
  
  return <button onClick={() => dispatch(logout())}>Logout</button>;
}
```

## 📊 Redux DevTools

### Installation

```bash
npm install @redux-devtools/extension
```

### Configuration

```javascript
// store.js
import { devToolsEnhancer } from '@redux-devtools/extension';

export const store = configureStore({
  reducer: {
    auth: authReducer
  },
  // DevTools sera disponible automatiquement
});
```

### Utilisation

1. Installer [Redux DevTools Chrome Extension](https://chrome.google.com/webstore)
2. Ouvrir DevTools (F12)
3. Aller à l'onglet "Redux"
4. Voir toutes les actions et l'état

## 🎓 Astuces Redux

### 1. Selector Memoization

```javascript
// ❌ Crée un nouvel objet à chaque render
const { user, token, isLoading } = useSelector(state => ({
  user: state.auth.user,
  token: state.auth.token,
  isLoading: state.auth.isLoading
}));

// ✅ Mieux - Sélectionne directement les valeurs
const user = useSelector(state => state.auth.user);
const token = useSelector(state => state.auth.token);
const isLoading = useSelector(state => state.auth.isLoading);
```

### 2. Immuabilité

Redux Toolkit utilise Immer en interne, donc la mutation est possible :

```javascript
reducers: {
  logout: (state) => {
    state.user = null;  // ✅ Redux Toolkit le gère!
    state.token = null;
  }
}
```

### 3. Normaliser l'état

Pour les données complexes :

```javascript
{
  auth: {
    users: {
      byId: {
        1: { id: 1, name: 'John' },
        2: { id: 2, name: 'Jane' }
      },
      allIds: [1, 2]
    }
  }
}
```

## 🔗 Relations avec les Thunks

### Pas d'accès aux arguments dans reducers

```javascript
// ❌ N'a pas accès aux credentials
reducers: {
  login: (state, action) => {
    // action.payload = ???
  }
}

// ✅ Les thunks le font
export const loginUser = createAsyncThunk(
  'auth/loginUser',
  async (credentials) => {  // ← Accès aux credentials!
    const response = await api.login(credentials);
    return response.data;
  }
);
```

## 📚 Structure Recommandée

```
client/
├── store/
│   ├── store.js
│   ├── authSlice.js      ← Auth logic
│   ├── userSlice.js      ← User profile
│   └── appSlice.js       ← App settings
├── hooks/
│   └── useAuth.js        ← Custom hook
├── components/
└── pages/
```

### Custom Hook

```javascript
// hooks/useAuth.js
import { useSelector, useDispatch } from 'react-redux';
import { logout } from '../store/authSlice';

export const useAuth = () => {
  const dispatch = useDispatch();
  const auth = useSelector(state => state.auth);
  
  return {
    ...auth,
    logout: () => dispatch(logout())
  };
};

// Usage
function MyComponent() {
  const { user, isAuthenticated, logout } = useAuth();
  // ...
}
```

## 🚀 Optimisations

### 1. Code Splitting des Slices

```javascript
// Charger les slices dynamiquement
const authSlice = require('./authSlice').default;
```

### 2. Selector Factories

```javascript
const selectUser = (state) => state.auth.user;
const selectIsAuthenticated = (state) => state.auth.isAuthenticated;

// Usage
const user = useSelector(selectUser);
```

### 3. Middleware Custom

```javascript
const authMiddleware = (store) => (next) => (action) => {
  // Custom logic avant action
  if (action.type === 'auth/logout/fulfilled') {
    // Faire quelque chose
  }
  return next(action);
};
```

---

## 📖 Ressources

- [Redux Toolkit Docs](https://redux-toolkit.js.org/)
- [Redux Style Guide](https://redux.js.org/style-guide/style-guide)
- [RTK Query](https://redux-toolkit.js.org/rtk-query/overview) - Pour les requêtes API

---

**Redux Toolkit rend Redux simple et facile!** 🚀
