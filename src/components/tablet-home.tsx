import { Button } from "./ui/button";
import { 
  MessageCircle, 
  MapPin, 
  QrCode, 
  Briefcase, 
  DollarSign, 
  Users,
  Car,
  Home,
  Shield
} from "lucide-react";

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

interface TabletHomeProps {
  playerData?: any;
}

export function TabletHome({ playerData }: TabletHomeProps) {
  const quickActions = [
    { 
      icon: MessageCircle, 
      label: 'Messages',
      action: () => {
        // Switch to messages tab or trigger message action
        postNUI('getMessages');
      }
    },
    { 
      icon: MapPin, 
      label: 'Map',
      action: () => {
        // Switch to map tab
      }
    },
    { 
      icon: QrCode, 
      label: 'Scan',
      action: () => {
        // Trigger QR code scanner
        console.log('QR Scanner not implemented yet');
      }
    },
  ];

  const recentApps = [
    { icon: Briefcase, label: 'Jobs', notifications: 0, tab: 'apps' },
    { icon: Car, label: 'Garage', notifications: 0, tab: 'apps' },
    { icon: Home, label: 'Properties', notifications: 0, tab: 'apps' },
    { icon: Shield, label: 'Police MDT', notifications: 0, tab: 'apps' },
    { icon: Users, label: 'Organizations', notifications: 0, tab: 'apps' },
    { icon: DollarSign, label: 'Banking', notifications: 0, tab: 'wallet' },
  ];

  // Format currency
  const formatCurrency = (amount: number) => {
    return new Intl.NumberFormat('en-US', {
      style: 'currency',
      currency: 'USD',
      minimumFractionDigits: 0
    }).format(amount);
  };

  const statusInfo = [
    { 
      label: 'Job', 
      value: playerData?.job || 'Unemployed' 
    },
    { 
      label: 'Balance', 
      value: playerData?.bank ? formatCurrency(playerData.bank) : '$0' 
    },
    { 
      label: 'Location', 
      value: playerData?.location?.street || 'Unknown' 
    },
  ];

  const handleQuickAction = (action: any) => {
    if (action.action) {
      action.action();
    }
  };

  return (
    <div className="p-8 space-y-8">
      {/* Welcome Message */}
      <div className="space-y-2">
        <h1 className="text-xl text-slate-100">Welcome back, {playerData?.name || 'User'}</h1>
        <p className="text-sm text-slate-400">
          {new Date().toLocaleDateString('en-US', { 
            weekday: 'long', 
            year: 'numeric', 
            month: 'long', 
            day: 'numeric' 
          })}
        </p>
      </div>

      {/* Quick Actions */}
      <div className="space-y-4">
        <h2 className="text-slate-100 text-sm uppercase tracking-wide opacity-60">Quick Actions</h2>
        <div className="flex gap-3">
          {quickActions.map((action, index) => {
            const Icon = action.icon;
            return (
              <Button
                key={index}
                variant="ghost"
                onClick={() => handleQuickAction(action)}
                className="h-12 px-4 rounded-lg bg-slate-800/50 hover:bg-slate-800 border-0 flex items-center gap-3 flex-1 justify-start"
              >
                <Icon className="w-5 h-5 text-teal-400" />
                <span className="text-slate-100">{action.label}</span>
              </Button>
            );
          })}
        </div>
      </div>

      {/* Recent Apps */}
      <div className="space-y-4">
        <h2 className="text-slate-100 text-sm uppercase tracking-wide opacity-60">Applications</h2>
        <div className="grid grid-cols-6 gap-4">
          {recentApps.map((app, index) => {
            const Icon = app.icon;
            return (
              <div
                key={index}
                onClick={() => {
                  // Switch to the appropriate tab or trigger app action
                  console.log(`Opening ${app.label}`);
                }}
                className="flex flex-col items-center gap-2 p-3 rounded-lg hover:bg-slate-800/30 cursor-pointer transition-all duration-200 relative group"
              >
                {app.notifications > 0 && (
                  <div className="absolute -top-1 -right-1 w-4 h-4 rounded-full bg-teal-500 text-[10px] text-white flex items-center justify-center">
                    {app.notifications}
                  </div>
                )}
                <div className="w-10 h-10 rounded-lg bg-transparent group-hover:bg-slate-800/20 flex items-center justify-center transition-colors">
                  <Icon className="w-5 h-5 text-slate-400 group-hover:text-teal-400 transition-colors" />
                </div>
                <span className="text-xs text-slate-400 text-center">{app.label}</span>
              </div>
            );
          })}
        </div>
      </div>

      {/* Status */}
      <div className="space-y-4">
        <h2 className="text-slate-100 text-sm uppercase tracking-wide opacity-60">Status</h2>
        <div className="flex gap-6">
          {statusInfo.map((item, index) => (
            <div key={index} className="flex flex-col gap-1">
              <span className="text-xs text-slate-400 uppercase tracking-wide">{item.label}</span>
              <span className="text-slate-100">{item.value}</span>
            </div>
          ))}
        </div>
      </div>

      {/* Vehicle Info (if in vehicle) */}
      {playerData?.vehicle && (
        <div className="space-y-4">
          <h2 className="text-slate-100 text-sm uppercase tracking-wide opacity-60">Current Vehicle</h2>
          <div className="bg-slate-800/30 rounded-lg p-4">
            <div className="flex justify-between items-center">
              <div>
                <p className="text-slate-100">{playerData.vehicle.model}</p>
                <p className="text-sm text-slate-400">Plate: {playerData.vehicle.plate}</p>
              </div>
              <div className="text-right">
                <p className="text-sm text-slate-400">Fuel: {Math.round(playerData.vehicle.fuel)}%</p>
                <p className="text-sm text-slate-400">Health: {Math.round(playerData.vehicle.engine)}%</p>
              </div>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}