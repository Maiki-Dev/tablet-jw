import { Wifi, Battery, Clock } from "lucide-react";
import { useState, useEffect } from "react";

export function TabletStatusBar() {
  const [currentTime, setCurrentTime] = useState("");

  useEffect(() => {
    const updateTime = () => {
      setCurrentTime(new Date().toLocaleTimeString('en-US', { 
        hour: '2-digit', 
        minute: '2-digit',
        hour12: false 
      }));
    };

    updateTime();
    const interval = setInterval(updateTime, 1000);
    return () => clearInterval(interval);
  }, []);

  return (
    <div className="h-16 flex items-center justify-between px-6 bg-gradient-to-r from-slate-800/90 to-slate-700/80 border-b border-slate-600/20">
      {/* Left: Title */}
      <div className="flex items-center gap-3">
        <div className="w-8 h-8 rounded-lg bg-teal-500 flex items-center justify-center">
          <span className="text-white font-semibold text-sm">AC</span>
        </div>
        <h1 className="text-slate-100 font-semibold">AC Tablet</h1>
      </div>

      {/* Right: Status Icons */}
      <div className="flex items-center gap-4">
        <div className="flex items-center gap-1 text-slate-300 text-sm">
          <Clock className="w-4 h-4" />
          <span>{currentTime}</span>
        </div>
        <div className="flex items-center text-teal-400">
          <Wifi className="w-4 h-4" />
        </div>
        <div className="flex items-center text-teal-400">
          <Battery className="w-4 h-4" />
          <span className="text-xs text-slate-300 ml-1">98%</span>
        </div>
      </div>
    </div>
  );
}