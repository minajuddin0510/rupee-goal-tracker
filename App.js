import React, { useState, useEffect } from 'react';
import './App.css';

function App() {
  const GOAL_AMOUNT = 100000;
  
  // State management
  const [totalSaved, setTotalSaved] = useState(0);
  const [dailyAmount, setDailyAmount] = useState('');
  const [savingsHistory, setSavingsHistory] = useState([]);
  const [showCelebration, setShowCelebration] = useState(false);

  // Load data from localStorage on mount
  useEffect(() => {
    const savedData = localStorage.getItem('savingsData');
    if (savedData) {
      const data = JSON.parse(savedData);
      setTotalSaved(data.totalSaved || 0);
      setSavingsHistory(data.history || []);
    }
  }, []);

  // Save data to localStorage whenever it changes
  useEffect(() => {
    const data = {
      totalSaved,
      history: savingsHistory
    };
    localStorage.setItem('savingsData', JSON.stringify(data));
  }, [totalSaved, savingsHistory]);

  // Check if goal is reached
  useEffect(() => {
    if (totalSaved >= GOAL_AMOUNT && totalSaved > 0) {
      setShowCelebration(true);
    } else {
      setShowCelebration(false);
    }
  }, [totalSaved]);

  // Calculate statistics
  const remainingAmount = Math.max(0, GOAL_AMOUNT - totalSaved);
  const percentageComplete = Math.min(100, (totalSaved / GOAL_AMOUNT) * 100);
  const daysOfSaving = savingsHistory.length;
  const averageDailySavings = daysOfSaving > 0 ? totalSaved / daysOfSaving : 0;

  // Format currency in Indian format
  const formatCurrency = (amount) => {
    return new Intl.NumberFormat('en-IN', {
      style: 'currency',
      currency: 'INR',
      maximumFractionDigits: 0
    }).format(amount);
  };

  // Format date
  const formatDate = (dateString) => {
    const date = new Date(dateString);
    return date.toLocaleDateString('en-IN', {
      day: '2-digit',
      month: 'short',
      year: 'numeric'
    });
  };

  // Handle adding daily savings
  const handleAddSavings = () => {
    const amount = parseFloat(dailyAmount);
    
    if (isNaN(amount) || amount <= 0) {
      alert('Please enter a valid amount');
      return;
    }

    const newTotal = totalSaved + amount;
    const newEntry = {
      id: Date.now(),
      date: new Date().toISOString(),
      amount: amount
    };

    setTotalSaved(newTotal);
    setSavingsHistory([newEntry, ...savingsHistory]);
    setDailyAmount('');
  };

  // Handle Enter key press
  const handleKeyPress = (e) => {
    if (e.key === 'Enter') {
      handleAddSavings();
    }
  };

  // Handle reset
  const handleReset = () => {
    if (window.confirm('Are you sure you want to reset all progress? This cannot be undone.')) {
      setTotalSaved(0);
      setSavingsHistory([]);
      setShowCelebration(false);
      localStorage.removeItem('savingsData');
    }
  };

  return (
    <div className="App">
      <div className="container">
        
        {/* Header */}
        <header className="header">
          <h1 className="title">Your Savings Goal</h1>
          <p className="goal-amount">{formatCurrency(GOAL_AMOUNT)}</p>
        </header>

        {/* Celebration Section */}
        {showCelebration && (
          <div className="celebration-card">
            <div className="celebration-content">
              <span className="celebration-emoji">🎉</span>
              <h2>Congratulations!</h2>
              <p>You've reached your savings goal!</p>
              <span className="celebration-emoji">🎊</span>
            </div>
          </div>
        )}

        {/* Main Progress Card */}
        <div className="main-card">
          <div className="progress-section">
            <div className="progress-header">
              <span>Progress</span>
              <span className="percentage">{percentageComplete.toFixed(1)}%</span>
            </div>
            <div className="progress-bar-container">
              <div 
                className={`progress-bar ${percentageComplete >= 100 ? 'complete' : ''}`}
                style={{ width: `${percentageComplete}%` }}
              >
                <div className="progress-shine"></div>
              </div>
            </div>
          </div>

          {/* Statistics Grid */}
          <div className="stats-grid">
            <div className="stat-item">
              <span className="stat-label">Amount Saved</span>
              <span className="stat-value primary">{formatCurrency(totalSaved)}</span>
            </div>
            <div className="stat-item">
              <span className="stat-label">Remaining</span>
              <span className="stat-value secondary">{formatCurrency(remainingAmount)}</span>
            </div>
          </div>
        </div>

        {/* Input Card */}
        <div className="input-card">
          <h3>Add Daily Savings</h3>
          <div className="input-group">
            <div className="input-wrapper">
              <span className="currency-symbol">₹</span>
              <input
                type="number"
                value={dailyAmount}
                onChange={(e) => setDailyAmount(e.target.value)}
                onKeyPress={handleKeyPress}
                placeholder="Enter amount"
                className="amount-input"
              />
            </div>
            <button onClick={handleAddSavings} className="add-button">
              Add
            </button>
          </div>
        </div>

        {/* Secondary Stats Card */}
        <div className="stats-card">
          <div className="stat-item-horizontal">
            <div className="stat-icon">📅</div>
            <div className="stat-content">
              <span className="stat-label-small">Days of Saving</span>
              <span className="stat-value-small">{daysOfSaving}</span>
            </div>
          </div>
          <div className="stat-item-horizontal">
            <div className="stat-icon">📊</div>
            <div className="stat-content">
              <span className="stat-label-small">Average Daily</span>
              <span className="stat-value-small">{formatCurrency(averageDailySavings)}</span>
            </div>
          </div>
        </div>

        {/* History Section */}
        {savingsHistory.length > 0 && (
          <div className="history-card">
            <h3>Recent Entries</h3>
            <div className="history-list">
              {savingsHistory.slice(0, 5).map((entry) => (
                <div key={entry.id} className="history-item">
                  <span className="history-date">{formatDate(entry.date)}</span>
                  <span className="history-amount">{formatCurrency(entry.amount)}</span>
                </div>
              ))}
            </div>
          </div>
        )}

        {/* Reset Button */}
        {(totalSaved > 0 || savingsHistory.length > 0) && (
          <button onClick={handleReset} className="reset-button">
            Reset Progress
          </button>
        )}

        {/* Footer */}
        <footer className="footer">
          <p>Keep saving consistently to reach your goal! 💪</p>
        </footer>

      </div>
    </div>
  );
}

export default App;
