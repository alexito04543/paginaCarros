// Configuration for external assets (models and heavy images)
export const ASSETS_CONFIG = {
  // GitHub raw URL base for models (will be replaced with your repo)
  MODELS_BASE_URL: 'https://raw.githubusercontent.com/alexito04543/sports-car-models/main',
  
  // Cloudinary backup (optional)
  CLOUDINARY_BASE_URL: 'https://res.cloudinary.com/YOUR_CLOUD_NAME/raw/upload',
  
  // Fallback for development
  LOCAL_BASE_URL: '',
  
  // Model paths configuration
  models: {
    ferrari: '/models/2016_ferrari_488_gtb.glb',
    lamborghini: '/models/lamborghini_huracan_evo.glb',
    mclaren: '/models/mclaren_720s.glb'
  },
  
  // Frame animation images
  frames: {
    basePath: '/images/carro3',
    totalFrames: 67,
    extension: '.jpg'
  }
};

// Environment-based asset URL resolver
export function getAssetUrl(path: string): string {
  // In development, use local assets
  if (process.env.NODE_ENV === 'development') {
    return ASSETS_CONFIG.LOCAL_BASE_URL + path;
  }
  
  // In production, use external CDN
  return ASSETS_CONFIG.MODELS_BASE_URL + path;
}

// Helper for model URLs
export function getModelUrl(modelName: keyof typeof ASSETS_CONFIG.models): string {
  const path = ASSETS_CONFIG.models[modelName];
  return getAssetUrl(path);
}

// Helper for frame animation URLs
export function getFrameUrl(frameNumber: number): string {
  const frameStr = frameNumber.toString().padStart(6, '0');
  const path = `${ASSETS_CONFIG.frames.basePath}/carro3_${frameStr}${ASSETS_CONFIG.frames.extension}`;
  
  // For frames, always use local in development, GitHub in production
  if (process.env.NODE_ENV === 'development') {
    return path;
  }
  return ASSETS_CONFIG.MODELS_BASE_URL + path;
}