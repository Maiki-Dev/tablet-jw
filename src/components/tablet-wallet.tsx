import { Card } from "./ui/card";
import { Button } from "./ui/button";
import { Badge } from "./ui/badge";
import { 
  CreditCard,
  DollarSign,
  ArrowUpRight,
  ArrowDownRight,
  Eye,
  EyeOff,
  Plus,
  Wallet,
  TrendingUp,
  History
} from "lucide-react";
import { useState } from "react";

export function TabletWallet() {
  const [showBalance, setShowBalance] = useState(true);

  const accounts = [
    {
      id: '1',
      name: 'Checking Account',
      balance: 127450,
      type: 'primary',
      accountNumber: '****2847'
    },
    {
      id: '2',
      name: 'Savings Account',
      balance: 58900,
      type: 'savings',
      accountNumber: '****9156'
    },
    {
      id: '3',
      name: 'Business Account',
      balance: 245120,
      type: 'business',
      accountNumber: '****7389'
    }
  ];

  const recentTransactions = [
    {
      id: '1',
      description: 'Salary Deposit - LSPD',
      amount: 5200,
      type: 'income',
      timestamp: '2 hours ago',
      category: 'Salary'
    },
    {
      id: '2',
      description: 'Gas Station Purchase',
      amount: -45,
      type: 'expense',
      timestamp: '5 hours ago',
      category: 'Fuel'
    },
    {
      id: '3',
      description: 'Property Tax Payment',
      amount: -1250,
      type: 'expense',
      timestamp: '1 day ago',
      category: 'Taxes'
    },
    {
      id: '4',
      description: 'ATM Withdrawal',
      amount: -200,
      type: 'expense',
      timestamp: '2 days ago',
      category: 'Cash'
    },
    {
      id: '5',
      description: 'Insurance Payout',
      amount: 8500,
      type: 'income',
      timestamp: '3 days ago',
      category: 'Insurance'
    }
  ];

  const quickActions = [
    { icon: ArrowUpRight, label: 'Transfer', color: 'bg-[var(--tw-primary)]' },
    { icon: ArrowDownRight, label: 'Request', color: 'bg-[var(--tw-accent)]' },
    { icon: Plus, label: 'Add Money', color: 'bg-green-600' },
    { icon: History, label: 'History', color: 'bg-orange-600' },
  ];

  const formatCurrency = (amount: number) => {
    return new Intl.NumberFormat('en-US', {
      style: 'currency',
      currency: 'USD',
      minimumFractionDigits: 0,
      maximumFractionDigits: 0,
    }).format(amount);
  };

  const totalBalance = accounts.reduce((sum, account) => sum + account.balance, 0);

  return (
    <div className="p-6 space-y-6">
      {/* Total Balance Card */}
      <Card className="p-6 bg-gradient-to-r from-[var(--tw-primary)] to-[var(--tw-accent)] border-none">
        <div className="flex items-center justify-between mb-4">
          <div className="flex items-center gap-3">
            <Wallet className="w-8 h-8 text-white" />
            <h2 className="text-xl font-semibold text-white">Total Balance</h2>
          </div>
          <Button
            variant="ghost"
            size="sm"
            onClick={() => setShowBalance(!showBalance)}
            className="text-white hover:bg-white/20"
          >
            {showBalance ? <Eye className="w-5 h-5" /> : <EyeOff className="w-5 h-5" />}
          </Button>
        </div>
        <div className="text-3xl font-bold text-white mb-2">
          {showBalance ? formatCurrency(totalBalance) : "••••••"}
        </div>
        <div className="flex items-center gap-2 text-white/80">
          <TrendingUp className="w-4 h-4" />
          <span className="text-sm">+2.5% from last month</span>
        </div>
      </Card>

      {/* Quick Actions */}
      <Card className="p-6 bg-[var(--tw-surface)] border-[var(--border)]">
        <h3 className="text-[var(--tw-text-primary)] font-semibold mb-4">Quick Actions</h3>
        <div className="grid grid-cols-4 gap-4">
          {quickActions.map((action, index) => {
            const Icon = action.icon;
            return (
              <Button
                key={index}
                className={`${action.color} hover:opacity-90 h-20 flex flex-col items-center gap-2 text-white`}
              >
                <Icon className="w-6 h-6" />
                <span className="text-sm">{action.label}</span>
              </Button>
            );
          })}
        </div>
      </Card>

      <div className="grid grid-cols-2 gap-6">
        {/* Accounts */}
        <Card className="p-6 bg-[var(--tw-surface)] border-[var(--border)]">
          <div className="flex items-center justify-between mb-4">
            <h3 className="text-[var(--tw-text-primary)] font-semibold">My Accounts</h3>
            <Button variant="ghost" size="sm">
              <Plus className="w-4 h-4" />
            </Button>
          </div>
          <div className="space-y-4">
            {accounts.map((account) => (
              <div
                key={account.id}
                className="p-4 rounded-lg bg-[var(--muted)] hover:bg-[var(--muted)]/80 cursor-pointer transition-colors"
              >
                <div className="flex items-center justify-between mb-2">
                  <div className="flex items-center gap-3">
                    <CreditCard className="w-5 h-5 text-[var(--tw-text-secondary)]" />
                    <span className="font-medium text-[var(--tw-text-primary)]">{account.name}</span>
                  </div>
                  <Badge
                    variant="outline"
                    className={`
                      ${account.type === 'primary' ? 'border-[var(--tw-primary)] text-[var(--tw-primary)]' : ''}
                      ${account.type === 'savings' ? 'border-green-500 text-green-400' : ''}
                      ${account.type === 'business' ? 'border-[var(--tw-accent)] text-[var(--tw-accent)]' : ''}
                    `}
                  >
                    {account.type}
                  </Badge>
                </div>
                <div className="flex items-center justify-between">
                  <span className="text-lg font-semibold text-[var(--tw-text-primary)]">
                    {showBalance ? formatCurrency(account.balance) : "••••••"}
                  </span>
                  <span className="text-sm text-[var(--tw-text-secondary)]">{account.accountNumber}</span>
                </div>
              </div>
            ))}
          </div>
        </Card>

        {/* Recent Transactions */}
        <Card className="p-6 bg-[var(--tw-surface)] border-[var(--border)]">
          <div className="flex items-center justify-between mb-4">
            <h3 className="text-[var(--tw-text-primary)] font-semibold">Recent Transactions</h3>
            <Button variant="ghost" size="sm" className="text-[var(--tw-primary)]">
              View All
            </Button>
          </div>
          <div className="space-y-3">
            {recentTransactions.map((transaction) => (
              <div
                key={transaction.id}
                className="flex items-center justify-between p-3 rounded-lg hover:bg-[var(--muted)] cursor-pointer transition-colors"
              >
                <div className="flex items-center gap-3">
                  <div className={`
                    w-10 h-10 rounded-full flex items-center justify-center
                    ${transaction.type === 'income' ? 'bg-green-500/20' : 'bg-red-500/20'}
                  `}>
                    {transaction.type === 'income' ? (
                      <ArrowDownRight className="w-5 h-5 text-green-400" />
                    ) : (
                      <ArrowUpRight className="w-5 h-5 text-red-400" />
                    )}
                  </div>
                  <div>
                    <p className="font-medium text-[var(--tw-text-primary)] text-sm">
                      {transaction.description}
                    </p>
                    <div className="flex items-center gap-2 mt-1">
                      <Badge variant="outline" className="text-xs">
                        {transaction.category}
                      </Badge>
                      <span className="text-xs text-[var(--tw-text-secondary)]">
                        {transaction.timestamp}
                      </span>
                    </div>
                  </div>
                </div>
                <span className={`
                  font-semibold
                  ${transaction.type === 'income' ? 'text-green-400' : 'text-red-400'}
                `}>
                  {transaction.type === 'income' ? '+' : ''}{formatCurrency(transaction.amount)}
                </span>
              </div>
            ))}
          </div>
        </Card>
      </div>
    </div>
  );
}