import { Home, MessageCircle, Map, Grid3X3, Settings, Wallet } from "lucide-react";
import { Button } from "./ui/button";

interface TabletNavigationProps {
  activeTab: string;
  onTabChange: (tab: string) => void;
}

const navigationItems = [
  { id: 'home', label: 'Home', icon: Home },
  { id: 'messages', label: 'Messages', icon: MessageCircle },
  { id: 'map', label: 'Map', icon: Map },
  { id: 'apps', label: 'Apps', icon: Grid3X3 },
  { id: 'wallet', label: 'Wallet', icon: Wallet },
  { id: 'settings', label: 'Settings', icon: Settings },
];

export function TabletNavigation({ activeTab, onTabChange }: TabletNavigationProps) {
  return (
    <div className="w-20 h-full bg-slate-800 border-r border-slate-600/20 flex flex-col items-center py-6 gap-2">
      {navigationItems.map((item) => {
        const isActive = activeTab === item.id;
        const Icon = item.icon;
        
        return (
          <Button
            key={item.id}
            variant="ghost"
            size="sm"
            onClick={() => onTabChange(item.id)}
            className={`
              w-16 h-16 flex flex-col items-center justify-center gap-1 rounded-xl transition-all duration-200
              ${isActive 
                ? 'bg-purple-600 text-white shadow-lg scale-105' 
                : 'text-slate-400 hover:text-slate-100 hover:bg-slate-700'
              }
            `}
          >
            <Icon className="w-6 h-6" />
            <span className="text-xs">{item.label}</span>
          </Button>
        );
      })}
    </div>
  );
}