import { Card } from "./ui/card";
import { Button } from "./ui/button";
import { Switch } from "./ui/switch";
import { Input } from "./ui/input";
import { Label } from "./ui/label";
import { 
  User,
  Smartphone,
  Palette,
  Gamepad2,
  Bell,
  Shield,
  Wifi,
  Volume2,
  Eye,
  Moon,
  Sun,
  Monitor,
  ChevronRight,
  Info
} from "lucide-react";
import { useState } from "react";

export function TabletSettings() {
  const [notifications, setNotifications] = useState(true);
  const [darkMode, setDarkMode] = useState(true);
  const [autoConnect, setAutoConnect] = useState(true);
  const [soundEnabled, setSoundEnabled] = useState(true);
  const [privateBrowsing, setPrivateBrowsing] = useState(false);
  
  const settingSections = [
    {
      title: 'Account',
      icon: User,
      items: [
        { label: 'Profile Information', action: true },
        { label: 'Change Password', action: true },
        { label: 'Two-Factor Authentication', action: true, badge: 'Enabled' },
        { label: 'Account Recovery', action: true },
      ]
    },
    {
      title: 'Device',
      icon: Smartphone,
      items: [
        { label: 'Device Name', value: 'AC Tablet Pro', input: true },
        { label: 'Auto Connect to WiFi', toggle: true, state: autoConnect, setState: setAutoConnect },
        { label: 'Storage Management', action: true, badge: '12.4 GB Free' },
        { label: 'System Update', action: true, badge: 'Up to date' },
      ]
    },
    {
      title: 'Appearance',
      icon: Palette,
      items: [
        { label: 'Theme Mode', toggle: true, state: darkMode, setState: setDarkMode, 
          customLabel: darkMode ? 'Dark Mode' : 'Light Mode' },
        { label: 'Font Size', action: true, value: 'Medium' },
        { label: 'Color Accent', action: true, value: 'Teal Blue' },
        { label: 'Background Blur', toggle: true, state: true },
      ]
    },
    {
      title: 'Controls',
      icon: Gamepad2,
      items: [
        { label: 'Haptic Feedback', toggle: true, state: true },
        { label: 'Touch Sensitivity', action: true, value: 'High' },
        { label: 'Gesture Controls', toggle: true, state: true },
        { label: 'Voice Commands', toggle: true, state: false },
      ]
    },
    {
      title: 'Privacy & Security',
      icon: Shield,
      items: [
        { label: 'App Permissions', action: true },
        { label: 'Private Browsing', toggle: true, state: privateBrowsing, setState: setPrivateBrowsing },
        { label: 'Location Services', toggle: true, state: true, badge: '12 apps' },
        { label: 'Data Backup', action: true, badge: 'Last: 2 hours ago' },
      ]
    },
    {
      title: 'Notifications',
      icon: Bell,
      items: [
        { label: 'Push Notifications', toggle: true, state: notifications, setState: setNotifications },
        { label: 'Sound & Vibration', toggle: true, state: soundEnabled, setState: setSoundEnabled },
        { label: 'Do Not Disturb', action: true, value: 'Off' },
        { label: 'Emergency Alerts', toggle: true, state: true },
      ]
    }
  ];

  return (
    <div className="p-6 space-y-6">
      {/* Header */}
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-semibold text-[var(--tw-text-primary)]">Settings</h1>
          <p className="text-sm text-[var(--tw-text-secondary)] mt-1">Manage your tablet preferences</p>
        </div>
        <Button variant="outline" size="sm" className="border-[var(--border)]">
          <Info className="w-4 h-4 mr-2" />
          About
        </Button>
      </div>

      {/* Quick Status */}
      <Card className="p-4 bg-[var(--tw-surface)] border-[var(--border)]">
        <div className="grid grid-cols-4 gap-4">
          <div className="flex items-center gap-3">
            <Wifi className="w-5 h-5 text-[var(--tw-primary)]" />
            <div>
              <p className="text-sm font-medium text-[var(--tw-text-primary)]">WiFi</p>
              <p className="text-xs text-[var(--tw-text-secondary)]">AC-Network</p>
            </div>
          </div>
          <div className="flex items-center gap-3">
            <Volume2 className="w-5 h-5 text-[var(--tw-primary)]" />
            <div>
              <p className="text-sm font-medium text-[var(--tw-text-primary)]">Volume</p>
              <p className="text-xs text-[var(--tw-text-secondary)]">85%</p>
            </div>
          </div>
          <div className="flex items-center gap-3">
            {darkMode ? (
              <Moon className="w-5 h-5 text-[var(--tw-primary)]" />
            ) : (
              <Sun className="w-5 h-5 text-[var(--tw-primary)]" />
            )}
            <div>
              <p className="text-sm font-medium text-[var(--tw-text-primary)]">Theme</p>
              <p className="text-xs text-[var(--tw-text-secondary)]">{darkMode ? 'Dark' : 'Light'}</p>
            </div>
          </div>
          <div className="flex items-center gap-3">
            <Shield className="w-5 h-5 text-green-400" />
            <div>
              <p className="text-sm font-medium text-[var(--tw-text-primary)]">Security</p>
              <p className="text-xs text-green-400">Protected</p>
            </div>
          </div>
        </div>
      </Card>

      {/* Settings Sections */}
      <div className="space-y-4">
        {settingSections.map((section, sectionIndex) => {
          const SectionIcon = section.icon;
          return (
            <Card key={sectionIndex} className="bg-[var(--tw-surface)] border-[var(--border)]">
              <div className="p-4 border-b border-[var(--border)]">
                <div className="flex items-center gap-3">
                  <SectionIcon className="w-5 h-5 text-[var(--tw-primary)]" />
                  <h3 className="font-semibold text-[var(--tw-text-primary)]">{section.title}</h3>
                </div>
              </div>
              <div className="p-4 space-y-3">
                {section.items.map((item, itemIndex) => (
                  <div key={itemIndex} className="flex items-center justify-between py-2">
                    <div className="flex-1">
                      <Label className="text-[var(--tw-text-primary)]">
                        {item.customLabel || item.label}
                      </Label>
                      {item.badge && (
                        <span className="ml-2 text-xs text-[var(--tw-text-secondary)] bg-[var(--muted)] px-2 py-1 rounded">
                          {item.badge}
                        </span>
                      )}
                    </div>
                    
                    <div className="flex items-center gap-2">
                      {item.input ? (
                        <Input
                          value={item.value || ''}
                          className="w-40 h-8 text-sm bg-[var(--input-background)] border-[var(--border)]"
                          readOnly
                        />
                      ) : item.toggle ? (
                        <Switch
                          checked={item.state || false}
                          onCheckedChange={item.setState}
                          className="data-[state=checked]:bg-[var(--tw-primary)]"
                        />
                      ) : item.action ? (
                        <>
                          {item.value && (
                            <span className="text-sm text-[var(--tw-text-secondary)] mr-2">
                              {item.value}
                            </span>
                          )}
                          <Button variant="ghost" size="sm" className="w-8 h-8 p-0">
                            <ChevronRight className="w-4 h-4" />
                          </Button>
                        </>
                      ) : null}
                    </div>
                  </div>
                ))}
              </div>
            </Card>
          );
        })}
      </div>

      {/* Footer Actions */}
      <Card className="p-4 bg-[var(--tw-surface)] border-[var(--border)]">
        <div className="flex gap-3">
          <Button variant="outline" className="flex-1 border-[var(--border)]">
            Export Settings
          </Button>
          <Button variant="outline" className="flex-1 border-[var(--border)]">
            Reset to Default
          </Button>
          <Button className="flex-1 bg-[var(--tw-primary)] hover:bg-[var(--tw-primary)]/90">
            Save Changes
          </Button>
        </div>
      </Card>
    </div>
  );
}