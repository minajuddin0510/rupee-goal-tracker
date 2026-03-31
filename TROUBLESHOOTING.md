# 🔧 Troubleshooting Guide

Common issues and their solutions:

---

## Installation Issues

### ❌ "npm is not recognized as an internal or external command"

**Problem:** Node.js is not installed or not in PATH

**Solution:**
1. Download Node.js from https://nodejs.org
2. Install the LTS version (Long Term Support)
3. Restart your terminal/command prompt
4. Test with: `node --version` and `npm --version`

---

### ❌ "Cannot find module 'react'"

**Problem:** Dependencies not installed

**Solution:**
```bash
npm install
```

If that fails:
```bash
rm -rf node_modules package-lock.json
npm install
```

---

### ❌ Setup.bat doesn't work / Files not moving

**Problem:** Permission issues or manual file placement needed

**Solution:** Follow manual setup in SETUP.md
1. Create `src/` and `public/` folders manually
2. Move App.js, App.css, index.js, index.css to `src/`
3. Create `public/index.html` (content in SETUP.md)
4. Run `npm install`

---

## Running Issues

### ❌ "Port 3000 is already in use"

**Problem:** Another app is using port 3000

**Solution Option 1:** Kill the process on port 3000
```bash
# Windows
netstat -ano | findstr :3000
taskkill /PID <PID_NUMBER> /F

# Or simply:
npm start -- --port 3001
```

**Solution Option 2:** Use a different port
```bash
npm start -- --port 3001
```

---

### ❌ "Module not found: Can't resolve './App'"

**Problem:** Incorrect folder structure

**Solution:**
Ensure your structure looks like:
```
minaj Fin/
├── src/
│   ├── App.js
│   ├── App.css
│   ├── index.js
│   └── index.css
├── public/
│   └── index.html
└── package.json
```

---

### ❌ Blank white screen / App not loading

**Problem:** Usually a JavaScript error or missing files

**Solution:**
1. Open browser console (F12)
2. Check for error messages
3. Ensure all files are in correct folders
4. Try hard refresh: Ctrl+Shift+R (Windows) or Cmd+Shift+R (Mac)
5. Clear browser cache

---

## Styling Issues

### ❌ App looks unstyled / Plain white background

**Problem:** CSS not loading

**Solution:**
1. Check that App.css is in `src/` folder
2. Verify import in App.js: `import './App.css';`
3. Hard refresh browser: Ctrl+Shift+R
4. Check browser console for CSS errors

---

### ❌ Fonts look different / Not using Inter font

**Problem:** Google Fonts not loading

**Solution:**
- Check internet connection (fonts load from Google)
- Wait a few seconds for fonts to load
- Hard refresh browser

---

## Data Issues

### ❌ Data not saving / Resets on page refresh

**Problem:** localStorage not working

**Solution:**
1. Check if you're in incognito/private mode (localStorage disabled)
2. Check browser settings - ensure localStorage is enabled
3. Check browser console for errors
4. Try a different browser

---

### ❌ "Are you sure you want to reset" popup not appearing

**Problem:** Browser blocking confirm dialogs

**Solution:**
- Check if you accidentally clicked "Don't show again"
- Check browser settings for blocked dialogs
- Open browser console to see confirmation

---

## Feature Issues

### ❌ Enter key doesn't submit amount

**Problem:** Focus not on input or JavaScript error

**Solution:**
1. Click inside the input field first
2. Check browser console for errors
3. Make sure you're typing numbers, not text

---

### ❌ Progress bar not animating

**Problem:** CSS transitions disabled or browser issue

**Solution:**
1. Check if browser has "reduced motion" enabled
2. Try a different browser
3. Hard refresh: Ctrl+Shift+R

---

### ❌ Celebration doesn't show at 100%

**Problem:** Logic issue or rounding error

**Solution:**
- Check if you've actually reached ₹1,00,000
- Try adding one more small amount
- Check browser console for errors

---

### ❌ History showing wrong dates

**Problem:** System timezone or date format

**Solution:**
- Check your system date/time settings
- The app uses your local timezone
- This is normal behavior

---

## Performance Issues

### ❌ App feels slow / Laggy animations

**Problem:** Browser performance or too many entries

**Solution:**
1. Close other browser tabs
2. Clear browser cache
3. Update browser to latest version
4. Try a different browser (Chrome recommended)

---

### ❌ High CPU usage

**Problem:** Development mode running

**Solution:**
- This is normal in development (npm start)
- For production, build with: `npm run build`
- Deploy the build folder

---

## Mobile Issues

### ❌ App not responsive on mobile

**Problem:** Viewport meta tag or CSS issue

**Solution:**
1. Check public/index.html has viewport meta tag
2. Hard refresh on mobile
3. Clear mobile browser cache

---

### ❌ Input keyboard doesn't show numbers

**Problem:** Input type not set correctly

**Solution:**
- The input should be type="number"
- Check App.js line with `<input type="number"...`
- This should work automatically on mobile

---

## Development Issues

### ❌ Hot reload not working / Changes not showing

**Problem:** React dev server cache

**Solution:**
1. Stop the server (Ctrl+C)
2. Clear cache: `rm -rf node_modules/.cache`
3. Restart: `npm start`
4. Hard refresh browser

---

### ❌ ESLint warnings/errors

**Problem:** Code style warnings

**Solution:**
- These are just warnings, app will still work
- To hide: Add `// eslint-disable-next-line` above the line
- Or disable ESLint in package.json

---

## Advanced Issues

### ❌ Build fails with errors

**Problem:** Missing dependencies or configuration

**Solution:**
```bash
# Clean install
rm -rf node_modules package-lock.json
npm install

# Try building again
npm run build
```

---

### ❌ Deployment issues

**Problem:** Build or hosting configuration

**Solution:**
1. Build first: `npm run build`
2. Deploy the `build/` folder, not root folder
3. Set homepage in package.json if using subdirectory
4. Check hosting provider documentation

---

## Still Having Issues?

### Debug Checklist:
- [ ] Node.js installed? (`node --version`)
- [ ] Dependencies installed? (`npm install` ran successfully)
- [ ] Correct folder structure? (src/, public/)
- [ ] All files in place? (App.js, App.css, etc.)
- [ ] Browser console errors? (F12 → Console tab)
- [ ] Internet connection? (for Google Fonts)
- [ ] Tried different browser?
- [ ] Tried on different device?

### How to Debug:
1. Open browser console (F12)
2. Look for red error messages
3. Read the error carefully
4. Google the error message
5. Check relevant file mentioned in error

### Reset Everything:
```bash
# Delete everything except source files
rm -rf node_modules package-lock.json build

# Reinstall
npm install

# Run again
npm start
```

---

## Get More Help

**Resources:**
- React Documentation: https://react.dev
- Node.js Documentation: https://nodejs.org/docs
- Stack Overflow: https://stackoverflow.com

**Check the code:**
- All code is commented in App.js
- CSS is organized in App.css
- Read START_HERE.md for setup guide

---

**Most issues are solved by:**
1. Reinstalling dependencies: `npm install`
2. Hard refresh browser: Ctrl+Shift+R
3. Checking browser console: F12
4. Following setup steps carefully

Good luck! 🍀
