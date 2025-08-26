// API Configuration
const API_CONFIG = {
  BASE_URL: 'http://localhost:5001',
  ENDPOINTS: {
    SCRAPE: '/api/scrape',
    SCRAPE_BATCH: '/api/scrape/batch',
    SCRAPE_VARIANTS: '/api/scrape/variants',
    HEALTH: '/health'
  }
};

// Helper function to build full API URL
export const buildApiUrl = (endpoint) => {
  return `${API_CONFIG.BASE_URL}${endpoint}`;
};

// Export endpoints with full URLs
export const API_URLS = {
  SCRAPE: buildApiUrl(API_CONFIG.ENDPOINTS.SCRAPE),
  SCRAPE_BATCH: buildApiUrl(API_CONFIG.ENDPOINTS.SCRAPE_BATCH),
  SCRAPE_VARIANTS: buildApiUrl(API_CONFIG.ENDPOINTS.SCRAPE_VARIANTS),
  HEALTH: buildApiUrl(API_CONFIG.ENDPOINTS.HEALTH)
};

export default API_CONFIG;
