import { useState, Suspense, lazy, useEffect } from "react";
import { TabletStatusBar } from "./components/tablet-status-bar";
import { TabletNavigation } from "./components/tablet-navigation";

// Lazy load components to prevent timeout issues
const TabletHome = lazy(() => import("./components/tablet-home").then(module => ({ default: module.TabletHome })));
const TabletMessages = lazy(() => import("./components/tablet-messages").then(module => ({ default: module.TabletMessages })));
const TabletMap = lazy(() => import("./components/tablet-map").then(module => ({ default: module.TabletMap })));
const TabletApps = lazy(() => import("./components/tablet-apps").then(module => ({ default: module.TabletApps })));
const TabletWallet = lazy(() => import("./components/tablet-wallet").then(module => ({ default: module.TabletWallet })));
const TabletSettings = lazy(() => import("./components/tablet-settings").then(module => ({ default: module.TabletSettings })));

// Loading component
function LoadingScreen() {
  return (
    <div className="flex items-center justify-center h-full">
      <div className="text-slate-400">Loading...</div>
    </div>
  );
}

// FiveM NUI Communication
declare global {
  interface Window {
    invokeNative?: any;
    GetParentResourceName?: () => string;
  }
}

function postNUI(event: string, data: any = {}) {
  if (window.GetParentResourceName) {
    fetch(`https://${window.GetParentResourceName()}/${event}`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: JSON.stringify(data),
    });
  }
}

export default function App() {
  const [activeTab, setActiveTab] = useState('home');
  const [isVisible, setIsVisible] = useState(false);
  const [playerData, setPlayerData] = useState(null);

  // FiveM NUI Message Handler
  useEffect(() => {
    const handleMessage = (event: MessageEvent) => {
      const { type, ...data } = event.data;

      switch (type) {
        case 'openTablet':
          setIsVisible(true);
          if (data.playerData) {
            setPlayerData(data.playerData);
          }
          break;
        case 'closeTablet':
          setIsVisible(false);
          break;
        case 'updatePlayerData':
          if (data.playerData) {
            setPlayerData(data.playerData);
          }
          break;
        case 'notification':
          // Handle notifications
          console.log(`${data.notificationType}: ${data.message}`);
          break;
        default:
          break;
      }
    };

    window.addEventListener('message', handleMessage);
    return () => window.removeEventListener('message', handleMessage);
  }, []);

  // Handle ESC key to close tablet
  useEffect(() => {
    const handleKeydown = (event: KeyboardEvent) => {
      if (event.key === 'Escape' && isVisible) {
        handleCloseTablet();
      }
    };

    window.addEventListener('keydown', handleKeydown);
    return () => window.removeEventListener('keydown', handleKeydown);
  }, [isVisible]);

  const handleCloseTablet = () => {
    postNUI('closeTablet');
    setIsVisible(false);
  };

  const renderContent = () => {
    switch (activeTab) {
      case 'home':
        return <TabletHome playerData={playerData} />;
      case 'messages':
        return <TabletMessages playerData={playerData} />;
      case 'map':
        return <TabletMap playerData={playerData} />;
      case 'apps':
        return <TabletApps playerData={playerData} />;
      case 'wallet':
        return <TabletWallet playerData={playerData} />;
      case 'settings':
        return <TabletSettings playerData={playerData} />;
      default:
        return <TabletHome playerData={playerData} />;
    }
  };

  // Don't render if not visible
  if (!isVisible) {
    return null;
  }

  return (
    <div className="min-h-screen flex items-center justify-center p-8 bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900">
      {/* Tablet Frame */}
      <div className="w-[1280px] h-[800px] bg-[color-mix(in_srgb,rgb(10_10_12)_75%,transparent)] rounded-2xl shadow-2xl overflow-hidden backdrop-blur-sm border border-white/10">
        {/* Status Bar */}
        <TabletStatusBar playerData={playerData} />
        
        {/* Main Content Area */}
        <div className="flex h-[calc(100%-4rem)]">
          {/* Navigation Sidebar */}
          <TabletNavigation 
            activeTab={activeTab} 
            onTabChange={setActiveTab} 
          />
          
          {/* Content Area */}
          <div className="flex-1 overflow-auto bg-gradient-to-br from-[color-mix(in_srgb,rgb(10_10_12)_75%,transparent)] to-slate-900/50">
            <Suspense fallback={<LoadingScreen />}>
              {renderContent()}
            </Suspense>
          </div>
        </div>

        {/* Close Button */}
        <button
          onClick={handleCloseTablet}
          className="absolute top-4 right-4 w-8 h-8 rounded-full bg-red-500/20 hover:bg-red-500/40 flex items-center justify-center text-red-400 hover:text-red-300 transition-colors"
        >
          ×
        </button>
      </div>

      {/* Background decorative elements */}
      <div className="fixed inset-0 -z-10 overflow-hidden pointer-events-none">
        <div className="absolute top-1/4 -left-20 w-80 h-80 bg-teal-500/10 rounded-full blur-3xl" />
        <div className="absolute bottom-1/4 -right-20 w-80 h-80 bg-purple-500/10 rounded-full blur-3xl" />
        <div className="absolute top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2 w-40 h-40 bg-teal-500/5 rounded-full blur-2xl" />
      </div>
    </div>
  );
}