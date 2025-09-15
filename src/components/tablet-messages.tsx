import { useState } from "react";
import { Card } from "./ui/card";
import { Button } from "./ui/button";
import { Input } from "./ui/input";
import { Avatar } from "./ui/avatar";
import { Badge } from "./ui/badge";
import { Search, Send, Phone, MoreHorizontal } from "lucide-react";

interface Conversation {
  id: string;
  name: string;
  lastMessage: string;
  timestamp: string;
  unread: number;
  avatar: string;
  status: 'online' | 'offline' | 'busy';
}

interface Message {
  id: string;
  content: string;
  timestamp: string;
  isOwn: boolean;
  type: 'text' | 'image';
}

export function TabletMessages() {
  const [selectedConversation, setSelectedConversation] = useState<string>('1');
  const [messageInput, setMessageInput] = useState('');

  const conversations: Conversation[] = [
    {
      id: '1',
      name: 'Officer Johnson',
      lastMessage: 'Copy that, heading to location now',
      timestamp: '2 min ago',
      unread: 2,
      avatar: '👮‍♂️',
      status: 'online'
    },
    {
      id: '2',
      name: 'Dispatch Center',
      lastMessage: 'All units, we have a 10-54 at Grove Street',
      timestamp: '5 min ago',
      unread: 0,
      avatar: '📻',
      status: 'online'
    },
    {
      id: '3',
      name: 'Marcus Williams',
      lastMessage: 'Thanks for the assist earlier',
      timestamp: '1 hour ago',
      unread: 0,
      avatar: '👤',
      status: 'busy'
    },
    {
      id: '4',
      name: 'Chief Mitchell',
      lastMessage: 'Meeting at 1400 hours today',
      timestamp: '2 hours ago',
      unread: 1,
      avatar: '🎖️',
      status: 'offline'
    },
  ];

  const messages: Message[] = [
    {
      id: '1',
      content: 'Unit 23, respond to disturbance call at Vinewood Boulevard',
      timestamp: '14:32',
      isOwn: false,
      type: 'text'
    },
    {
      id: '2',
      content: 'Copy that, en route to location. ETA 5 minutes',
      timestamp: '14:33',
      isOwn: true,
      type: 'text'
    },
    {
      id: '3',
      content: 'Backup requested at scene, possible suspect armed',
      timestamp: '14:45',
      isOwn: false,
      type: 'text'
    },
    {
      id: '4',
      content: 'Copy that, heading to location now',
      timestamp: '14:46',
      isOwn: true,
      type: 'text'
    },
  ];

  const getStatusColor = (status: string) => {
    switch (status) {
      case 'online': return 'bg-green-500';
      case 'busy': return 'bg-yellow-500';
      case 'offline': return 'bg-gray-500';
      default: return 'bg-gray-500';
    }
  };

  const currentConversation = conversations.find(c => c.id === selectedConversation);

  return (
    <div className="flex h-full">
      {/* Conversations List */}
      <div className="w-80 bg-[var(--tw-surface)] border-r border-[var(--border)] flex flex-col">
        {/* Search Header */}
        <div className="p-4 border-b border-[var(--border)]">
          <div className="relative">
            <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 w-4 h-4 text-[var(--tw-text-secondary)]" />
            <Input
              placeholder="Search conversations..."
              className="pl-10 bg-[var(--input-background)] border-[var(--border)]"
            />
          </div>
        </div>

        {/* Conversations */}
        <div className="flex-1 overflow-y-auto">
          {conversations.map((conversation) => (
            <div
              key={conversation.id}
              onClick={() => setSelectedConversation(conversation.id)}
              className={`
                p-4 border-b border-[var(--border)] cursor-pointer transition-colors
                ${selectedConversation === conversation.id 
                  ? 'bg-[var(--tw-accent)]/10 border-l-2 border-l-[var(--tw-accent)]' 
                  : 'hover:bg-[var(--muted)]'
                }
              `}
            >
              <div className="flex items-center gap-3">
                <div className="relative">
                  <div className="w-12 h-12 rounded-full bg-[var(--muted)] flex items-center justify-center">
                    <span className="text-lg">{conversation.avatar}</span>
                  </div>
                  <div className={`absolute -bottom-0 -right-0 w-3 h-3 rounded-full border-2 border-[var(--tw-surface)] ${getStatusColor(conversation.status)}`} />
                </div>
                <div className="flex-1 min-w-0">
                  <div className="flex items-center justify-between mb-1">
                    <h3 className="font-medium text-[var(--tw-text-primary)] truncate">{conversation.name}</h3>
                    <span className="text-xs text-[var(--tw-text-secondary)]">{conversation.timestamp}</span>
                  </div>
                  <div className="flex items-center justify-between">
                    <p className="text-sm text-[var(--tw-text-secondary)] truncate">{conversation.lastMessage}</p>
                    {conversation.unread > 0 && (
                      <Badge className="bg-[var(--tw-primary)] text-white text-xs ml-2">
                        {conversation.unread}
                      </Badge>
                    )}
                  </div>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* Chat Area */}
      <div className="flex-1 flex flex-col">
        {/* Chat Header */}
        {currentConversation && (
          <div className="h-16 px-6 flex items-center justify-between bg-[var(--tw-surface)] border-b border-[var(--border)]">
            <div className="flex items-center gap-3">
              <div className="relative">
                <div className="w-10 h-10 rounded-full bg-[var(--muted)] flex items-center justify-center">
                  <span>{currentConversation.avatar}</span>
                </div>
                <div className={`absolute -bottom-0 -right-0 w-3 h-3 rounded-full border-2 border-[var(--tw-surface)] ${getStatusColor(currentConversation.status)}`} />
              </div>
              <div>
                <h3 className="font-medium text-[var(--tw-text-primary)]">{currentConversation.name}</h3>
                <p className="text-xs text-[var(--tw-text-secondary)] capitalize">{currentConversation.status}</p>
              </div>
            </div>
            <div className="flex items-center gap-2">
              <Button variant="ghost" size="sm">
                <Phone className="w-4 h-4" />
              </Button>
              <Button variant="ghost" size="sm">
                <MoreHorizontal className="w-4 h-4" />
              </Button>
            </div>
          </div>
        )}

        {/* Messages */}
        <div className="flex-1 p-6 overflow-y-auto space-y-4">
          {messages.map((message) => (
            <div
              key={message.id}
              className={`flex ${message.isOwn ? 'justify-end' : 'justify-start'}`}
            >
              <div
                className={`
                  max-w-xs lg:max-w-md px-4 py-2 rounded-xl
                  ${message.isOwn 
                    ? 'bg-[var(--tw-primary)] text-white ml-4' 
                    : 'bg-[var(--muted)] text-[var(--tw-text-primary)] mr-4'
                  }
                `}
              >
                <p className="text-sm">{message.content}</p>
                <p className={`text-xs mt-1 ${message.isOwn ? 'text-white/70' : 'text-[var(--tw-text-secondary)]'}`}>
                  {message.timestamp}
                </p>
              </div>
            </div>
          ))}
        </div>

        {/* Message Input */}
        <div className="p-4 border-t border-[var(--border)] bg-[var(--tw-surface)]">
          <div className="flex items-center gap-2">
            <Input
              value={messageInput}
              onChange={(e) => setMessageInput(e.target.value)}
              placeholder="Type a message..."
              className="flex-1 bg-[var(--input-background)] border-[var(--border)]"
              onKeyPress={(e) => {
                if (e.key === 'Enter' && messageInput.trim()) {
                  setMessageInput('');
                }
              }}
            />
            <Button 
              size="sm"
              className="bg-[var(--tw-primary)] hover:bg-[var(--tw-primary)]/90"
              disabled={!messageInput.trim()}
            >
              <Send className="w-4 h-4" />
            </Button>
          </div>
        </div>
      </div>
    </div>
  );
}