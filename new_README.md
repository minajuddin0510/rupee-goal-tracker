# 💰 Rupee Goal Tracker

A professional savings tracker app to help you reach your ₹1,00,000 goal. Built with React and deployed on Vercel.

![Savings Tracker](https://img.shields.io/badge/React-18.2.0-blue)
![License](https://img.shields.io/badge/License-MIT-green)

## ✨ Features

- **Animated Progress Bar** - Visual representation of your savings progress
- **Daily Input System** - Easy tracking of daily savings
- **Real-Time Statistics** - Live updates of amount saved, remaining, and percentage
- **Savings History** - View your last 5 entries with dates
- **Goal Celebration** - Special animation when you reach 100%
- **Data Persistence** - All data saved locally in your browser
- **Indian Currency Format** - Properly formatted as ₹X,XX,XXX
- **Fully Responsive** - Works perfectly on mobile, tablet, and desktop

## 🚀 Live Demo

[View Live App](https://your-vercel-url.vercel.app)

## 📱 Screenshots

*Add screenshots here after deployment*

## 🛠️ Tech Stack

- React 18.2.0
- Pure CSS3 (no UI frameworks)
- LocalStorage for data persistence
- Intl API for Indian number formatting

## 💻 Local Development

### Prerequisites

- Node.js (v14 or higher)
- npm or yarn

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/rupee-goal-tracker.git
cd rupee-goal-tracker
```

2. Install dependencies:
```bash
npm install
```

3. Start the development server:
```bash
npm start
```

4. Open [http://localhost:3000](http://localhost:3000) in your browser

## 📦 Build for Production

```bash
npm run build
```

This creates an optimized production build in the `build` folder.

## 🌐 Deployment

### Deploy to Vercel

1. Push your code to GitHub
2. Import your repository on [Vercel](https://vercel.com)
3. Vercel will auto-detect Create React App and deploy

Or use Vercel CLI:
```bash
npm install -g vercel
vercel
```

## 🎯 How to Use

1. **Set Your Goal**: Default is ₹1,00,000 (editable in code)
2. **Add Daily Savings**: Enter amount and click "Add" or press Enter
3. **Track Progress**: Watch your progress bar and statistics update
4. **View History**: See your last 5 savings entries
5. **Celebrate**: Reach 100% to see the celebration animation!
6. **Reset**: Start over anytime with the reset button

## 🎨 Customization

### Change Goal Amount

Edit `src/App.js` line 6:
```javascript
const GOAL_AMOUNT = 100000; // Change to your desired goal
```

### Change Colors

Edit `src/App.css` CSS variables (lines 4-14):
```css
:root {
  --color-primary: #2563eb;
  --color-accent: #3b82f6;
  /* ... more colors */
}
```

## 📄 License

This project is licensed under the MIT License.

## 🤝 Contributing

Contributions are welcome! Feel free to open issues or submit pull requests.

## 📧 Contact

For questions or feedback, please open an issue on GitHub.

---

**Happy Saving! 💰**
