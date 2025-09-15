import { useState } from "react";
import { Card } from "./ui/card";
import { Button } from "./ui/button";
import { Input } from "./ui/input";
import { Badge } from "./ui/badge";
import { 
  Search, 
  Navigation, 
  MapPin, 
  Crosshair,
  Layers,
  Zap,
  Car,
  Home,
  Briefcase,
  AlertTriangle
} from "lucide-react";

interface POI {
  id: string;
  name: string;
  type: 'police' | 'hospital' | 'shop' | 'garage' | 'job' | 'residence' | 'alert';
  distance: string;
  coordinates: { x: number; y: number };
  description: string;
}

export function TabletMap() {
  const [selectedPOI, setSelectedPOI] = useState<string | null>(null);
  const [searchQuery, setSearchQuery] = useState('');
  const [mapLayer, setMapLayer] = useState<'satellite' | 'streets' | 'terrain'>('streets');

  const pois: POI[] = [
    {
      id: '1',
      name: 'Mission Row Police Station',
      type: 'police',
      distance: '0.2 km',
      coordinates: { x: 45, y: 35 },
      description: 'Main police headquarters for Los Santos'
    },
    {
      id: '2',
      name: 'Pillbox Hill Medical',
      type: 'hospital',
      distance: '1.1 km',
      coordinates: { x: 60, y: 50 },
      description: 'Primary hospital and emergency services'
    },
    {
      id: '3',
      name: 'LS Customs',
      type: 'garage',
      distance: '0.8 km',
      coordinates: { x: 30, y: 70 },
      description: 'Vehicle modification and repair shop'
    },
    {
      id: '4',
      name: '24/7 Store',
      type: 'shop',
      distance: '0.3 km',
      coordinates: { x: 55, y: 25 },
      description: 'Convenience store with basic supplies'
    },
    {
      id: '5',
      name: 'Active Pursuit',
      type: 'alert',
      distance: '2.1 km',
      coordinates: { x: 70, y: 40 },
      description: 'High-speed chase in progress'
    },
  ];

  const getIconForType = (type: string) => {
    switch (type) {
      case 'police': return '🚔';
      case 'hospital': return '🏥';
      case 'shop': return '🏪';
      case 'garage': return '🔧';
      case 'job': return '💼';
      case 'residence': return '🏠';
      case 'alert': return '🚨';
      default: return '📍';
    }
  };

  const getColorForType = (type: string) => {
    switch (type) {
      case 'police': return 'text-blue-400';
      case 'hospital': return 'text-red-400';
      case 'shop': return 'text-green-400';
      case 'garage': return 'text-orange-400';
      case 'job': return 'text-purple-400';
      case 'residence': return 'text-yellow-400';
      case 'alert': return 'text-red-500 animate-pulse';
      default: return 'text-[var(--tw-text-secondary)]';
    }
  };

  const selectedPOIData = pois.find(poi => poi.id === selectedPOI);

  return (
    <div className="relative h-full bg-gradient-to-br from-slate-900 to-slate-800">
      {/* Search Bar */}
      <div className="absolute top-6 left-6 z-10 w-80">
        <div className="relative">
          <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 w-4 h-4 text-[var(--tw-text-secondary)]" />
          <Input
            value={searchQuery}
            onChange={(e) => setSearchQuery(e.target.value)}
            placeholder="Search locations..."
            className="pl-10 bg-[var(--input-background)]/90 backdrop-blur-md border-[var(--border)]"
          />
        </div>
      </div>

      {/* Map Controls */}
      <div className="absolute top-6 right-6 z-10 flex flex-col gap-2">
        <Button
          variant="secondary"
          size="sm"
          className="w-10 h-10 p-0 bg-[var(--input-background)]/90 backdrop-blur-md"
        >
          <Crosshair className="w-4 h-4" />
        </Button>
        <Button
          variant="secondary"
          size="sm"
          className="w-10 h-10 p-0 bg-[var(--input-background)]/90 backdrop-blur-md"
        >
          <Layers className="w-4 h-4" />
        </Button>
      </div>

      {/* Map Area (Simulated) */}
      <div className="relative w-full h-full overflow-hidden">
        {/* Grid Background */}
        <div className="absolute inset-0 opacity-10">
          <svg width="100%" height="100%" className="stroke-current text-[var(--tw-text-secondary)]">
            <defs>
              <pattern id="grid" width="40" height="40" patternUnits="userSpaceOnUse">
                <path d="M 40 0 L 0 0 0 40" fill="none" strokeWidth="1" />
              </pattern>
            </defs>
            <rect width="100%" height="100%" fill="url(#grid)" />
          </svg>
        </div>

        {/* Map Roads (Simulated) */}
        <svg className="absolute inset-0 w-full h-full">
          <path d="M 0 200 Q 300 180 600 200 T 1200 220" stroke="rgba(230, 238, 247, 0.2)" strokeWidth="4" fill="none" />
          <path d="M 200 0 Q 220 300 240 600 T 260 1200" stroke="rgba(230, 238, 247, 0.2)" strokeWidth="4" fill="none" />
          <path d="M 400 100 Q 500 300 600 400 T 800 600" stroke="rgba(230, 238, 247, 0.2)" strokeWidth="3" fill="none" />
        </svg>

        {/* POI Markers */}
        {pois.map((poi) => (
          <div
            key={poi.id}
            onClick={() => setSelectedPOI(poi.id)}
            className={`
              absolute cursor-pointer transform -translate-x-1/2 -translate-y-1/2 z-20
              transition-all duration-200 hover:scale-110
              ${selectedPOI === poi.id ? 'scale-125' : ''}
            `}
            style={{ 
              left: `${poi.coordinates.x}%`, 
              top: `${poi.coordinates.y}%` 
            }}
          >
            <div className={`
              w-8 h-8 rounded-full flex items-center justify-center text-lg
              ${poi.type === 'alert' ? 'bg-red-500 animate-pulse' : 'bg-[var(--tw-surface)]'}
              border-2 border-white shadow-lg
            `}>
              <span className={getColorForType(poi.type)}>
                {getIconForType(poi.type)}
              </span>
            </div>
            {selectedPOI === poi.id && (
              <div className="absolute top-full left-1/2 transform -translate-x-1/2 mt-1">
                <div className="bg-[var(--tw-surface)] rounded-lg px-2 py-1 shadow-lg border border-[var(--border)]">
                  <span className="text-xs text-[var(--tw-text-primary)] whitespace-nowrap">{poi.name}</span>
                </div>
              </div>
            )}
          </div>
        ))}

        {/* Player Location */}
        <div className="absolute top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2 z-30">
          <div className="w-4 h-4 rounded-full bg-[var(--tw-primary)] border-2 border-white shadow-lg animate-pulse" />
          <div className="absolute inset-0 w-4 h-4 rounded-full bg-[var(--tw-primary)] opacity-30 animate-ping" />
        </div>
      </div>

      {/* Minimap */}
      <Card className="absolute bottom-6 right-6 w-48 h-36 p-2 bg-[var(--tw-surface)]/90 backdrop-blur-md border-[var(--border)]">
        <div className="relative w-full h-full bg-slate-700 rounded-lg overflow-hidden">
          <div className="absolute inset-2">
            {/* Minimap content */}
            <div className="w-full h-full bg-gradient-to-br from-slate-600 to-slate-800 rounded">
              <div className="absolute top-1/2 left-1/2 w-2 h-2 bg-[var(--tw-primary)] rounded-full transform -translate-x-1/2 -translate-y-1/2" />
            </div>
          </div>
        </div>
      </Card>

      {/* POI Details Bottom Sheet */}
      {selectedPOIData && (
        <Card className="absolute bottom-0 left-0 right-0 bg-[var(--tw-surface)]/95 backdrop-blur-md border-t border-[var(--border)] rounded-t-2xl">
          <div className="p-6">
            <div className="flex items-center justify-between mb-4">
              <div className="flex items-center gap-3">
                <div className="text-2xl">{getIconForType(selectedPOIData.type)}</div>
                <div>
                  <h3 className="text-lg font-semibold text-[var(--tw-text-primary)]">{selectedPOIData.name}</h3>
                  <p className="text-sm text-[var(--tw-text-secondary)]">{selectedPOIData.description}</p>
                </div>
              </div>
              <Badge variant="outline" className="border-[var(--tw-primary)] text-[var(--tw-primary)]">
                {selectedPOIData.distance}
              </Badge>
            </div>
            
            <div className="flex gap-3">
              <Button className="flex-1 bg-[var(--tw-primary)] hover:bg-[var(--tw-primary)]/90">
                <Navigation className="w-4 h-4 mr-2" />
                Navigate
              </Button>
              <Button variant="outline" className="flex-1 border-[var(--tw-accent)] text-[var(--tw-accent)]">
                <MapPin className="w-4 h-4 mr-2" />
                Mark Location
              </Button>
              <Button variant="ghost" size="sm" onClick={() => setSelectedPOI(null)}>
                ×
              </Button>
            </div>
          </div>
        </Card>
      )}
    </div>
  );
}