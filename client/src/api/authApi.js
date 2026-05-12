import { apiClient } from './client';

export const authApi = {
  login: async (credentials) => {
    const { data } = await apiClient.post('/auth/login', credentials);
    return data;
  },

  register: async (userData) => {
    const { data } = await apiClient.post('/auth/register', userData);
    return data;
  },

  verify: async () => {
    const { data } = await apiClient.post('/auth/verify');
    return data;
  }
};
