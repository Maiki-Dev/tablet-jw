import { useState } from "react";
import { Card } from "./ui/card";
import { Button } from "./ui/button";
import { Input } from "./ui/input";
import { Badge } from "./ui/badge";
import { 
  Search, 
  Download,
  Star,
  MoreHorizontal,
  Briefcase,
  Car,
  Home,
  Shield,
  Users,
  DollarSign,
  Camera,
  Music,
  Phone,
  Calendar,
  FileText,
  Tool
} from "lucide-react";

interface App {
  id: string;
  name: string;
  icon: any;
  category: 'work' | 'personal' | 'utility' | 'entertainment';
  installed: boolean;
  rating: number;
  size: string;
  developer: string;
  description: string;
  isPinned?: boolean;
}

export function TabletApps() {
  const [searchQuery, setSearchQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState<string>('all');
  const [contextMenu, setContextMenu] = useState<string | null>(null);

  const apps: App[] = [
    {
      id: '1',
      name: 'Job Center',
      icon: Briefcase,
      category: 'work',
      installed: true,
      rating: 4.5,
      size: '2.1 MB',
      developer: 'AC CORE',
      description: 'Find and manage your jobs in Los Santos',
      isPinned: true
    },
    {
      id: '2',
      name: 'Garage Manager',
      icon: Car,
      category: 'utility',
      installed: true,
      rating: 4.8,
      size: '3.2 MB',
      developer: 'AC CORE',
      description: 'Manage your vehicles and garage'
    },
    {
      id: '3',
      name: 'Property Manager',
      icon: Home,
      category: 'utility',
      installed: true,
      rating: 4.3,
      size: '2.8 MB',
      developer: 'AC CORE',
      description: 'Buy, sell, and manage properties'
    },
    {
      id: '4',
      name: 'Police MDT',
      icon: Shield,
      category: 'work',
      installed: true,
      rating: 4.9,
      size: '5.1 MB',
      developer: 'LSPD',
      description: 'Mobile data terminal for law enforcement'
    },
    {
      id: '5',
      name: 'Banking Plus',
      icon: DollarSign,
      category: 'utility',
      installed: true,
      rating: 4.7,
      size: '1.9 MB',
      developer: 'Maze Bank',
      description: 'Advanced banking and financial services'
    },
    {
      id: '6',
      name: 'Organizations',
      icon: Users,
      category: 'work',
      installed: false,
      rating: 4.2,
      size: '2.5 MB',
      developer: 'AC CORE',
      description: 'Manage your crew and organization'
    },
    {
      id: '7',
      name: 'Camera Pro',
      icon: Camera,
      category: 'entertainment',
      installed: false,
      rating: 4.4,
      size: '8.3 MB',
      developer: 'LifeInvader',
      description: 'Professional photography tools'
    },
    {
      id: '8',
      name: 'iFruit Music',
      icon: Music,
      category: 'entertainment',
      installed: false,
      rating: 4.6,
      size: '12.1 MB',
      developer: 'iFruit Inc',
      description: 'Stream music and radio stations'
    },
  ];

  const categories = [
    { id: 'all', name: 'All Apps' },
    { id: 'work', name: 'Work' },
    { id: 'utility', name: 'Utility' },
    { id: 'entertainment', name: 'Entertainment' },
    { id: 'personal', name: 'Personal' },
  ];

  const filteredApps = apps.filter(app => {
    const matchesSearch = app.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
                         app.description.toLowerCase().includes(searchQuery.toLowerCase());
    const matchesCategory = selectedCategory === 'all' || app.category === selectedCategory;
    return matchesSearch && matchesCategory;
  });

  const installedApps = filteredApps.filter(app => app.installed);
  const availableApps = filteredApps.filter(app => !app.installed);

  const handleContextMenu = (appId: string, event: React.MouseEvent) => {
    event.preventDefault();
    setContextMenu(contextMenu === appId ? null : appId);
  };

  return (
    <div className="p-6 space-y-6">
      {/* Search and Filter */}
      <div className="flex gap-4">
        <div className="flex-1 relative">
          <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 w-4 h-4 text-[var(--tw-text-secondary)]" />
          <Input
            value={searchQuery}
            onChange={(e) => setSearchQuery(e.target.value)}
            placeholder="Search apps..."
            className="pl-10 bg-[var(--input-background)] border-[var(--border)]"
          />
        </div>
        <div className="flex gap-2">
          {categories.map((category) => (
            <Button
              key={category.id}
              variant={selectedCategory === category.id ? "default" : "outline"}
              size="sm"
              onClick={() => setSelectedCategory(category.id)}
              className={`
                ${selectedCategory === category.id 
                  ? 'bg-[var(--tw-accent)] text-white' 
                  : 'border-[var(--border)] text-[var(--tw-text-secondary)]'
                }
              `}
            >
              {category.name}
            </Button>
          ))}
        </div>
      </div>

      {/* Installed Apps */}
      {installedApps.length > 0 && (
        <div>
          <h2 className="text-lg font-semibold text-[var(--tw-text-primary)] mb-4">Installed Apps</h2>
          <div className="grid grid-cols-4 gap-4">
            {installedApps.map((app) => {
              const Icon = app.icon;
              return (
                <div
                  key={app.id}
                  className="relative group"
                  onContextMenu={(e) => handleContextMenu(app.id, e)}
                >
                  <Card className="p-4 bg-[var(--tw-surface)] border-[var(--border)] hover:border-[var(--tw-primary)] transition-colors cursor-pointer">
                    <div className="flex flex-col items-center gap-3">
                      {app.isPinned && (
                        <Badge className="absolute top-2 right-2 w-2 h-2 p-0 bg-[var(--tw-accent)]" />
                      )}
                      <div className="w-16 h-16 rounded-xl bg-[var(--muted)] flex items-center justify-center">
                        <Icon className="w-8 h-8 text-[var(--tw-primary)]" />
                      </div>
                      <div className="text-center">
                        <h3 className="font-medium text-[var(--tw-text-primary)] text-sm">{app.name}</h3>
                        <p className="text-xs text-[var(--tw-text-secondary)] mt-1">{app.size}</p>
                      </div>
                    </div>
                  </Card>

                  {/* Context Menu */}
                  {contextMenu === app.id && (
                    <Card className="absolute top-full left-0 z-10 mt-1 bg-[var(--tw-surface)] border-[var(--border)] shadow-lg">
                      <div className="py-2 min-w-[120px]">
                        <button className="w-full px-3 py-2 text-left text-sm text-[var(--tw-text-primary)] hover:bg-[var(--muted)]">
                          Open
                        </button>
                        <button className="w-full px-3 py-2 text-left text-sm text-[var(--tw-text-primary)] hover:bg-[var(--muted)]">
                          {app.isPinned ? 'Unpin' : 'Pin to Home'}
                        </button>
                        <button className="w-full px-3 py-2 text-left text-sm text-[var(--tw-danger)] hover:bg-[var(--muted)]">
                          Uninstall
                        </button>
                      </div>
                    </Card>
                  )}
                </div>
              );
            })}
          </div>
        </div>
      )}

      {/* Available Apps */}
      {availableApps.length > 0 && (
        <div>
          <h2 className="text-lg font-semibold text-[var(--tw-text-primary)] mb-4">Available Apps</h2>
          <div className="space-y-3">
            {availableApps.map((app) => {
              const Icon = app.icon;
              return (
                <Card key={app.id} className="p-4 bg-[var(--tw-surface)] border-[var(--border)]">
                  <div className="flex items-center gap-4">
                    <div className="w-16 h-16 rounded-xl bg-[var(--muted)] flex items-center justify-center">
                      <Icon className="w-8 h-8 text-[var(--tw-primary)]" />
                    </div>
                    <div className="flex-1">
                      <div className="flex items-center justify-between mb-2">
                        <h3 className="font-medium text-[var(--tw-text-primary)]">{app.name}</h3>
                        <div className="flex items-center gap-2">
                          <div className="flex items-center gap-1">
                            <Star className="w-4 h-4 text-yellow-400 fill-current" />
                            <span className="text-sm text-[var(--tw-text-secondary)]">{app.rating}</span>
                          </div>
                          <Button size="sm" className="bg-[var(--tw-primary)] hover:bg-[var(--tw-primary)]/90">
                            <Download className="w-4 h-4 mr-1" />
                            Install
                          </Button>
                        </div>
                      </div>
                      <p className="text-sm text-[var(--tw-text-secondary)] mb-2">{app.description}</p>
                      <div className="flex items-center gap-4 text-xs text-[var(--tw-text-secondary)]">
                        <span>{app.developer}</span>
                        <span>{app.size}</span>
                        <Badge variant="outline" className="border-[var(--tw-accent)] text-[var(--tw-accent)]">
                          {app.category}
                        </Badge>
                      </div>
                    </div>
                  </div>
                </Card>
              );
            })}
          </div>
        </div>
      )}

      {/* Click outside to close context menu */}
      {contextMenu && (
        <div 
          className="fixed inset-0 z-0" 
          onClick={() => setContextMenu(null)}
        />
      )}
    </div>
  );
}