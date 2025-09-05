'use client';

import { Suspense, useEffect, useRef, useState } from 'react';
import { Canvas } from '@react-three/fiber';
import { OrbitControls, Environment, useGLTF, Center, Html, useProgress } from '@react-three/drei';
import { CarColor } from '@/types/car';
import * as THREE from 'three';

// Loader component
function Loader() {
  const { progress } = useProgress();
  return (
    <Html center>
      <div className="text-white text-center">
        <div className="text-4xl mb-2">🏎️</div>
        <div className="text-sm">{progress.toFixed(0)}% cargado</div>
      </div>
    </Html>
  );
}

// Error boundary fallback
function ErrorFallback({ error }: { error?: string }) {
  return (
    <div className="w-full h-full flex items-center justify-center bg-gradient-to-br from-gray-900 to-black rounded-lg">
      <div className="text-center p-4">
        <div className="text-4xl mb-4">⚠️</div>
        <div className="text-white mb-2">Error cargando modelo 3D</div>
        <div className="text-gray-400 text-sm">{error || 'Por favor, recarga la página'}</div>
      </div>
    </div>
  );
}

// Car Model Component with cleanup
function CarModel({ modelPath, color, metallic }: { modelPath: string; color: string; metallic: boolean }) {
  const { scene } = useGLTF(modelPath) as any; // eslint-disable-line @typescript-eslint/no-explicit-any
  const modelRef = useRef<THREE.Group>(null);

  useEffect(() => {
    if (scene) {
      // Apply color to all mesh materials
      scene.traverse((child: any) => { // eslint-disable-line @typescript-eslint/no-explicit-any
        if (child instanceof THREE.Mesh) {
          if (child.material) {
            // Clone material to avoid affecting other instances
            const material = child.material.clone();
            
            if (material instanceof THREE.MeshStandardMaterial || material instanceof THREE.MeshPhysicalMaterial) {
              material.color = new THREE.Color(color);
              material.metalness = metallic ? 0.9 : 0.3;
              material.roughness = metallic ? 0.1 : 0.4;
              material.envMapIntensity = 1.5;
            }
            
            child.material = material;
          }
        }
      });
    }
  }, [scene, color, metallic]);

  // Cleanup on unmount
  useEffect(() => {
    return () => {
      // Dispose of geometries and materials
      if (scene) {
        scene.traverse((child: any) => { // eslint-disable-line @typescript-eslint/no-explicit-any
          if (child instanceof THREE.Mesh) {
            child.geometry?.dispose();
            if (child.material) {
              if (Array.isArray(child.material)) {
                child.material.forEach((mat: any) => mat?.dispose()); // eslint-disable-line @typescript-eslint/no-explicit-any
              } else {
                child.material?.dispose();
              }
            }
          }
        });
      }
    };
  }, [scene]);

  return (
    <Center>
      <primitive ref={modelRef} object={scene} scale={1.5} />
    </Center>
  );
}

// Preload models
function preloadModel(path: string) {
  useGLTF.preload(path);
}

interface SimpleCarViewerProps {
  modelPath: string;
  selectedColor: CarColor;
  className?: string;
}

export function SimpleCarViewer({ modelPath, selectedColor, className = '' }: SimpleCarViewerProps) {
  const [mounted, setMounted] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const canvasRef = useRef<HTMLCanvasElement>(null);

  // Check if component is mounted on client
  useEffect(() => {
    setMounted(true);
    
    // Preload the model
    try {
      preloadModel(modelPath);
    } catch (err) {
      console.error('Error preloading model:', err);
      setError('Error al precargar el modelo');
    }

    // Cleanup WebGL context on unmount  
    const currentRef = canvasRef.current;
    return () => {
      if (currentRef) {
        const gl = currentRef.getContext('webgl2') || currentRef.getContext('webgl');
        if (gl) {
          const loseContext = gl.getExtension('WEBGL_lose_context');
          if (loseContext) {
            loseContext.loseContext();
          }
        }
      }
    };
  }, [modelPath]);

  // Don't render on server
  if (!mounted) {
    return (
      <div className={`w-full h-full flex items-center justify-center ${className}`}>
        <div className="text-4xl animate-pulse">🏎️</div>
      </div>
    );
  }

  // Show error state
  if (error) {
    return <ErrorFallback error={error} />;
  }

  return (
    <div className={`w-full h-full ${className}`}>
      <Canvas
        ref={canvasRef}
        shadows
        camera={{ position: [5, 2, 5], fov: 45 }}
        gl={{
          antialias: true,
          toneMapping: THREE.ACESFilmicToneMapping,
          powerPreference: "high-performance",
          alpha: false,
          preserveDrawingBuffer: false
        }}
        onCreated={(state) => {
          // Optimize renderer settings
          state.gl.shadowMap.enabled = true;
          state.gl.shadowMap.type = THREE.PCFSoftShadowMap;
        }}
        onError={(error) => {
          console.error('Canvas error:', error);
          setError('Error al inicializar el visor 3D');
        }}
      >
        <Suspense fallback={<Loader />}>
          <ambientLight intensity={0.5} />
          <spotLight
            position={[10, 10, 10]}
            angle={0.15}
            penumbra={1}
            intensity={1}
            castShadow
            shadow-mapSize={2048}
          />
          
          <CarModel 
            modelPath={modelPath}
            color={selectedColor.hex}
            metallic={selectedColor.metallic || false}
          />
          
          <Environment preset="studio" background={false} />
          
          <OrbitControls
            enablePan={false}
            enableZoom={true}
            maxPolarAngle={Math.PI / 2}
            minDistance={3}
            maxDistance={10}
            autoRotate
            autoRotateSpeed={0.5}
          />
        </Suspense>
      </Canvas>
    </div>
  );
}

// Cleanup GLTF cache on module unload
if (typeof window !== 'undefined') {
  window.addEventListener('beforeunload', () => {
    // Clear all GLTF cache
    try {
      (useGLTF as any).clear(); // eslint-disable-line @typescript-eslint/no-explicit-any
    } catch (error) {
      console.warn('Error clearing GLTF cache:', error);
    }
  });
}