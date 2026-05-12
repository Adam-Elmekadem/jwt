import { useEffect } from 'react';
import { useDispatch, useSelector } from 'react-redux';
import { verifyToken } from './store/authSlice';
import Auth from './pages/Auth';
import Dashboard from './pages/Dashboard';
import './index.css';

function App() {
  const dispatch = useDispatch();
  const { isAuthenticated, token } = useSelector(state => state.auth);

  useEffect(() => {
    if (token) {
      dispatch(verifyToken());
    }
  }, [token, dispatch]);

  return (
    <div className="bg-gray-50 min-h-screen">
      {isAuthenticated ? <Dashboard /> : <Auth />}
    </div>
  );
}

export default App;
