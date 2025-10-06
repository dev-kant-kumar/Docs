#!/bin/bash

# Redux Toolkit Documentation - Getting Started Content Generator
# This script creates complete content for the Getting Started section

set -e

echo "📦 Creating Getting Started Section Content..."
echo ""

# Check if we're in the right directory
if [ ! -d "docs/01-getting-started" ]; then
    echo "❌ Error: 'docs/01-getting-started' directory not found!"
    echo "Please run the structure creation script first"
    exit 1
fi

# =============================================================================
# 1. INDEX.MD - Getting Started Overview
# =============================================================================

cat > docs/01-getting-started/index.md << 'EOF'
# Getting Started with Redux Toolkit

> **Everything you need to start building with Redux Toolkit in under 15 minutes**

Welcome! This section will get you up and running with Redux Toolkit and RTK Query. Whether you're brand new to Redux or migrating from the old Redux patterns, we'll guide you through every step.

---

## 🎯 What You'll Learn

By the end of this section, you'll be able to:

- ✅ Install Redux Toolkit in your project
- ✅ Set up your Redux store
- ✅ Create your first slice
- ✅ Connect React components to Redux
- ✅ Structure your Redux code properly

---

## 📚 Section Contents

### 1. [Installation](installation.md)
**Time: 2 minutes**

Learn how to install Redux Toolkit and its dependencies using npm, yarn, or pnpm.

```bash
npm install @reduxjs/toolkit react-redux
```

### 2. [Quick Start](quick-start.md) ⭐ **Start Here!**
**Time: 5 minutes**

Build your first Redux Toolkit app in just 5 minutes. A complete working counter app that demonstrates core concepts.

### 3. [Project Setup](project-setup.md)
**Time: 10 minutes**

Complete guide to setting up a production-ready Redux Toolkit project with best practices.

### 4. [Folder Structure](folder-structure.md)
**Time: 5 minutes**

Learn how to organize your Redux code for scalability and maintainability.

---

## 🚦 Choose Your Path

### 🟢 Absolute Beginner
**Never used Redux before?**

1. Read [What is Redux Toolkit?](../02-core-concepts/redux-toolkit-intro.md) (5 min)
2. Follow [Quick Start](quick-start.md) (5 min)
3. Complete [Project Setup](project-setup.md) (10 min)

### 🟡 Know Redux Basics
**Used Redux before?**

1. Skim [Quick Start](quick-start.md) to see the differences
2. Review [Folder Structure](folder-structure.md)
3. Jump to [Redux Toolkit Deep Dive](../03-redux-toolkit/index.md)

### 🔴 Migrating from Old Redux
**Have an existing Redux app?**

1. Read [Quick Start](quick-start.md) to see modern patterns
2. Check [Migration Guide](../06-best-practices/migration.md)
3. Review [Best Practices](../06-best-practices/index.md)

---

## ⚡ Quick Reference

### Installation Command
```bash
npm install @reduxjs/toolkit react-redux
```

### Minimal Setup (3 files)
```
src/
├── app/
│   └── store.js          # Configure store
├── features/
│   └── counter/
│       └── counterSlice.js   # Create slice
└── App.jsx               # Use in components
```

### Core APIs You'll Use
- `configureStore()` - Create Redux store
- `createSlice()` - Create state slice
- `useSelector()` - Read state in components
- `useDispatch()` - Dispatch actions

---

## 💡 Key Concepts Preview

Before diving in, here are the core concepts you'll encounter:

### Store
The single source of truth for your application state.

```javascript
import { configureStore } from '@reduxjs/toolkit';

const store = configureStore({
  reducer: {
    counter: counterReducer,
  },
});
```

### Slice
A collection of Redux reducer logic and actions for a single feature.

```javascript
import { createSlice } from '@reduxjs/toolkit';

const counterSlice = createSlice({
  name: 'counter',
  initialState: { value: 0 },
  reducers: {
    increment: (state) => { state.value += 1; },
  },
});
```

### Hooks
React hooks to interact with Redux store.

```javascript
import { useSelector, useDispatch } from 'react-redux';

function Counter() {
  const count = useSelector((state) => state.counter.value);
  const dispatch = useDispatch();

  return <button onClick={() => dispatch(increment())}>
    Count: {count}
  </button>;
}
```

---

## 🎓 Learning Tips

### 1. **Type Along** 🎹
Don't just read - type the code yourself. Muscle memory helps learning stick.

### 2. **Experiment** 🔬
Change values, break things, see what happens. That's how you learn!

### 3. **Use DevTools** 🛠️
Install Redux DevTools browser extension - it's invaluable for debugging.

### 4. **Start Small** 🌱
Begin with simple examples, then gradually add complexity.

### 5. **Read Error Messages** 📖
Redux Toolkit has helpful error messages - read them carefully!

---

## 🎯 Prerequisites

Before starting, you should be comfortable with:

- ✅ JavaScript ES6+ (arrow functions, destructuring, modules)
- ✅ React basics (components, props, hooks)
- ✅ npm/yarn package management

**Not comfortable yet?** Check these resources:
- [JavaScript ES6 Tutorial](https://javascript.info/)
- [React Official Tutorial](https://react.dev/learn)
- [npm Documentation](https://docs.npmjs.com/)

---

## 🚀 Ready to Start?

**[Begin with Quick Start →](quick-start.md)**

Or jump to any section:
- [Installation Guide](installation.md)
- [Complete Project Setup](project-setup.md)
- [Folder Structure Guide](folder-structure.md)

---

## ❓ Common Questions

**Q: Do I need to learn old Redux first?**
A: No! Redux Toolkit is easier and more intuitive. Start here.

**Q: Can I use Redux Toolkit with TypeScript?**
A: Absolutely! We'll show TypeScript examples throughout.

**Q: Will this work with Next.js/Vite/CRA?**
A: Yes! Redux Toolkit works with any React setup.

**Q: How long will it take to learn?**
A: Basics in 1 hour, comfortable in 1 day, proficient in 1 week.

---

**[← Back to Documentation Home](../../README.md)** | **[Next: Installation →](installation.md)**
EOF

echo "✅ Created index.md"

# =============================================================================
# 2. INSTALLATION.MD - Installation Guide
# =============================================================================

cat > docs/01-getting-started/installation.md << 'EOF'
# Installation

> **Get Redux Toolkit and React-Redux installed in your project**

---

## 📦 Quick Install

Redux Toolkit requires two packages:

```bash
npm install @reduxjs/toolkit react-redux
```

That's it! You're ready to start using Redux Toolkit.

---

## 📋 Package Manager Options

Choose your preferred package manager:

### npm
```bash
npm install @reduxjs/toolkit react-redux
```

### Yarn
```bash
yarn add @reduxjs/toolkit react-redux
```

### pnpm
```bash
pnpm add @reduxjs/toolkit react-redux
```

### Bun
```bash
bun add @reduxjs/toolkit react-redux
```

---

## 📚 What Gets Installed?

### @reduxjs/toolkit
The official Redux Toolkit package includes:

- ✅ `configureStore()` - Simplified store setup
- ✅ `createSlice()` - Easy reducer creation
- ✅ `createAsyncThunk()` - Async logic
- ✅ `createEntityAdapter()` - Normalized data
- ✅ `createSelector()` - Memoized selectors
- ✅ **RTK Query** - Data fetching and caching
- ✅ **Immer** - Immutable updates
- ✅ **Redux DevTools** - Built-in integration
- ✅ **Redux Thunk** - Async middleware

**Package size:** ~12 KB gzipped (production build)

### react-redux
Official React bindings for Redux:

- ✅ `<Provider>` - Make store available to React
- ✅ `useSelector()` - Read state in components
- ✅ `useDispatch()` - Dispatch actions
- ✅ `useStore()` - Access store directly

**Package size:** ~5 KB gzipped

---

## 🆕 Starting a New Project?

If you're starting fresh, we recommend using a template:

### Create React App with Redux Template
```bash
npx create-react-app my-app --template redux
```

### Vite with Redux
```bash
npm create vite@latest my-app -- --template react
cd my-app
npm install @reduxjs/toolkit react-redux
```

### Next.js with Redux
```bash
npx create-next-app@latest my-app
cd my-app
npm install @reduxjs/toolkit react-redux
```

---

## 🔍 Verify Installation

Create a test file to verify everything installed correctly:

```javascript
// test-redux.js
import { configureStore, createSlice } from '@reduxjs/toolkit';
import { Provider, useSelector } from 'react-redux';

console.log('✅ Redux Toolkit installed successfully!');
console.log('✅ React-Redux installed successfully!');
```

Run it:
```bash
node test-redux.js
```

You should see the success messages without errors.

---

## 🛠️ Development Tools

### Redux DevTools Extension (Highly Recommended!)

Install the browser extension:

- **Chrome:** [Redux DevTools - Chrome Web Store](https://chrome.google.com/webstore/detail/redux-devtools)
- **Firefox:** [Redux DevTools - Firefox Add-ons](https://addons.mozilla.org/en-US/firefox/addon/reduxdevtools/)
- **Edge:** [Redux DevTools - Edge Add-ons](https://microsoftedge.microsoft.com/addons/detail/redux-devtools)

**Why you need it:**
- 🔍 Inspect every state change
- ⏮️ Time-travel debugging
- 📊 Visualize state tree
- 📈 Monitor performance
- 🎯 Track action dispatch

---

## 📦 Optional Packages

You might want these later:

### Redux Persist (State Persistence)
```bash
npm install redux-persist
```
**Use case:** Save state to localStorage

### Reselect (Advanced Selectors)
```bash
npm install reselect
```
**Note:** Now included in Redux Toolkit! No need to install separately.

### TypeScript Types (if using TypeScript)
```bash
npm install --save-dev @types/react-redux
```
**Note:** Redux Toolkit includes TypeScript types by default!

---

## ⚙️ Configuration Check

After installation, your `package.json` should include:

```json
{
  "dependencies": {
    "@reduxjs/toolkit": "^2.0.0",
    "react": "^18.0.0",
    "react-redux": "^9.0.0"
  }
}
```

**Current versions:**
- Redux Toolkit: v2.x (latest)
- React-Redux: v9.x (latest)
- Minimum React version: 18.0+

---

## 🚨 Troubleshooting

### Error: Cannot find module '@reduxjs/toolkit'

**Solution:** Install the package
```bash
npm install @reduxjs/toolkit react-redux
```

### Peer Dependency Warnings

**Example:**
```
npm WARN react-redux@9.0.0 requires a peer of react@^18.0.0
```

**Solution:** Update React to version 18+
```bash
npm install react@latest react-dom@latest
```

### Module Resolution Issues

If using TypeScript and getting import errors:

**tsconfig.json:**
```json
{
  "compilerOptions": {
    "moduleResolution": "node",
    "esModuleInterop": true
  }
}
```

### Build Size Concerns

Redux Toolkit is tree-shakeable. Only imported features are included in your bundle.

**Example:** If you only use `createSlice`, you won't bundle RTK Query.

---

## ✅ Installation Complete!

You now have:
- ✅ Redux Toolkit installed
- ✅ React-Redux bindings installed
- ✅ Redux DevTools ready (if you installed the extension)

---

## 🎯 Next Steps

**[Continue to Quick Start →](quick-start.md)**

Build your first Redux Toolkit app in 5 minutes!

Or explore:
- [Project Setup Guide](project-setup.md) - Complete configuration
- [Folder Structure](folder-structure.md) - Organize your code

---

**[← Back to Getting Started](index.md)** | **[Next: Quick Start →](quick-start.md)**
EOF

echo "✅ Created installation.md"

# =============================================================================
# 3. QUICK-START.MD - 5-Minute Tutorial
# =============================================================================

cat > docs/01-getting-started/quick-start.md << 'EOF'
# Quick Start Guide

> **Build your first Redux Toolkit app in 5 minutes ⚡**

This tutorial will teach you Redux Toolkit fundamentals by building a simple counter app. You'll learn by doing!

---

## 🎯 What We're Building

A counter app with:
- ➕ Increment button
- ➖ Decrement button
- 🎲 Random increment button
- 📊 Live count display

**Time to complete:** 5 minutes
**Lines of code:** ~60 lines total

---

## 📋 Prerequisites

```bash
# 1. You have Node.js installed
node --version  # Should be 16.x or higher

# 2. You have a React app
# If not, create one:
npx create-vite@latest my-redux-app -- --template react
cd my-redux-app

# 3. Install Redux Toolkit
npm install @reduxjs/toolkit react-redux
```

---

## 🚀 Step-by-Step Tutorial

### Step 1: Configure the Store (2 minutes)

Create the Redux store configuration file:

**File:** `src/app/store.js`

```javascript
import { configureStore } from '@reduxjs/toolkit';
import counterReducer from '../features/counter/counterSlice';

export const store = configureStore({
  reducer: {
    counter: counterReducer,
  },
});
```

**What's happening:**
- `configureStore` creates the Redux store with good defaults
- `reducer` object contains all our state slices
- `counter` is the key in state (accessible via `state.counter`)

---

### Step 2: Create a Slice (2 minutes)

Create your first slice with state and reducers:

**File:** `src/features/counter/counterSlice.js`

```javascript
import { createSlice } from '@reduxjs/toolkit';

const initialState = {
  value: 0,
};

export const counterSlice = createSlice({
  name: 'counter',
  initialState,
  reducers: {
    increment: (state) => {
      // Redux Toolkit uses Immer, so we can "mutate" state directly
      state.value += 1;
    },
    decrement: (state) => {
      state.value -= 1;
    },
    incrementByAmount: (state, action) => {
      state.value += action.payload;
    },
  },
});

// Export actions
export const { increment, decrement, incrementByAmount } = counterSlice.actions;

// Export reducer
export default counterSlice.reducer;
```

**What's happening:**
- `createSlice` generates actions and reducers in one step
- `initialState` defines the starting state
- `reducers` contains functions that update state
- Actions are automatically created (e.g., `increment()`, `decrement()`)

**🎉 Magic moment:** Notice how we write `state.value += 1` directly? Redux Toolkit uses Immer internally, so you can write "mutating" logic that is actually immutable!

---

### Step 3: Provide Store to React (1 minute)

Wrap your app with the Redux Provider:

**File:** `src/main.jsx` (or `src/index.jsx`)

```javascript
import React from 'react';
import ReactDOM from 'react-dom/client';
import { Provider } from 'react-redux';
import { store } from './app/store';
import App from './App';
import './index.css';

ReactDOM.createRoot(document.getElementById('root')).render(
  <React.StrictMode>
    <Provider store={store}>
      <App />
    </Provider>
  </React.StrictMode>
);
```

**What's happening:**
- `<Provider>` makes the store available to all components
- Wrap your entire app with it

---

### Step 4: Use Redux in Components (2 minutes)

Connect your component to Redux:

**File:** `src/App.jsx`

```javascript
import React from 'react';
import { useSelector, useDispatch } from 'react-redux';
import { increment, decrement, incrementByAmount } from './features/counter/counterSlice';

function App() {
  // Read state from store
  const count = useSelector((state) => state.counter.value);

  // Get dispatch function
  const dispatch = useDispatch();

  return (
    <div style={{ padding: '40px', textAlign: 'center' }}>
      <h1>Redux Toolkit Counter</h1>

      <div style={{ fontSize: '48px', margin: '20px' }}>
        {count}
      </div>

      <div style={{ display: 'flex', gap: '10px', justifyContent: 'center' }}>
        <button onClick={() => dispatch(decrement())}>
          ➖ Decrement
        </button>

        <button onClick={() => dispatch(increment())}>
          ➕ Increment
        </button>

        <button onClick={() => dispatch(incrementByAmount(5))}>
          🎯 Add 5
        </button>
      </div>
    </div>
  );
}

export default App;
```

**What's happening:**
- `useSelector` reads data from the Redux store
- `useDispatch` returns the dispatch function to send actions
- Clicking buttons dispatches actions that update state
- Component automatically re-renders when state changes

---

## 🎉 Run Your App!

```bash
npm run dev
```

Open http://localhost:5173 (or the URL shown in terminal)

You should see a working counter! 🎊

---

## 🧠 What You Just Learned

### Core Concepts

1. **Store** - Central state container
   ```javascript
   configureStore({ reducer: {...} })
   ```

2. **Slice** - Feature's state + reducers
   ```javascript
   createSlice({ name, initialState, reducers })
   ```

3. **Actions** - Objects describing what happened
   ```javascript
   dispatch(increment())
   ```

4. **Reducers** - Functions that update state
   ```javascript
   increment: (state) => { state.value += 1 }
   ```

5. **Selectors** - Functions that read state
   ```javascript
   useSelector((state) => state.counter.value)
   ```

---

## 📊 Data Flow Diagram

```
┌─────────────────────────────────────────────┐
│                                             │
│  User clicks button                         │
│         ↓                                   │
│  dispatch(increment())                      │
│         ↓                                   │
│  Redux Store receives action                │
│         ↓                                   │
│  Reducer updates state                      │
│         ↓                                   │
│  Component re-renders with new state        │
│         ↓                                   │
│  UI shows updated count                     │
│                                             │
└─────────────────────────────────────────────┘
```

---

## ✅ Complete Code Structure

Your project should now look like:

```
my-redux-app/
├── src/
│   ├── app/
│   │   └── store.js                 ✅ Store configuration
│   ├── features/
│   │   └── counter/
│   │       └── counterSlice.js      ✅ Counter slice
│   ├── App.jsx                      ✅ Main component
│   └── main.jsx                     ✅ Provider setup
└── package.json
```

---

## 🎯 Challenge: Add More Features!

Now that you understand the basics, try adding:

### 1. Reset Button
```javascript
// In counterSlice.js, add to reducers:
reset: (state) => {
  state.value = 0;
}

// In App.jsx:
<button onClick={() => dispatch(reset())}>
  🔄 Reset
</button>
```

### 2. Double Button
```javascript
// In counterSlice.js:
double: (state) => {
  state.value *= 2;
}
```

### 3. Input Field
```javascript
// In App.jsx:
const [amount, setAmount] = React.useState(0);

<input
  type="number"
  value={amount}
  onChange={(e) => setAmount(Number(e.target.value))}
/>
<button onClick={() => dispatch(incrementByAmount(amount))}>
  Add Amount
</button>
```

---

## 🐛 Common Issues & Fixes

### Issue: "Cannot read property 'value' of undefined"

**Cause:** Slice not added to store

**Fix:** Check `store.js`
```javascript
export const store = configureStore({
  reducer: {
    counter: counterReducer, // ← Make sure this is here
  },
});
```

---

### Issue: "dispatch is not a function"

**Cause:** Missing Provider or hooks used outside Provider

**Fix:** Wrap app with `<Provider store={store}>`

---

### Issue: "Actions must be plain objects"

**Cause:** Forgot to call action creator

**Wrong:**
```javascript
dispatch(increment)  // ❌ Missing ()
```

**Correct:**
```javascript
dispatch(increment())  // ✅ Called as function
```

---

## 🎓 What's Next?

You've built your first Redux Toolkit app! 🎊

### Continue Learning:

1. **[Complete Project Setup](project-setup.md)** - Production-ready configuration
2. **[Folder Structure](folder-structure.md)** - Organize larger apps
3. **[Async Logic](../03-redux-toolkit/create-async-thunk.md)** - Handle API calls
4. **[RTK Query](../04-rtk-query/queries.md)** - Data fetching made easy

### Try These Tutorials:

- [Todo App Tutorial](../08-real-world-examples/todo-app/overview.md)
- [Blog with API](../08-real-world-examples/blog-app/overview.md)
- [More Recipes](../07-recipes/index.md)

---

## 💡 Key Takeaways

✅ Redux Toolkit simplifies Redux dramatically
✅ `createSlice` auto-generates actions and reducers
✅ Immer allows "mutating" state safely
✅ `useSelector` reads state, `useDispatch` sends actions
✅ Only 3 files needed for basic Redux setup

---

**Congratulations! You're now a Redux Toolkit developer!** 🎉

**[← Back to Getting Started](index.md)** | **[Next: Project Setup →](project-setup.md)**
EOF

echo "✅ Created quick-start.md"

echo ""
echo "✨ Getting Started content created successfully!"
echo ""
echo "📊 Summary:"
echo "  ✓ index.md - Overview and navigation"
echo "  ✓ installation.md - Complete installation guide"
echo "  ✓ quick-start.md - 5-minute tutorial with working code"
echo ""
echo "📝 Still to create:"
echo "  - project-setup.md (Complete project configuration)"
echo "  - folder-structure.md (Detailed folder organization)"
echo ""
echo "🎯 Content Stats:"
echo "  - Total words: ~3,500"
echo "  - Code examples: 15+"
echo "  - Diagrams: 2"
echo "  - Sections: 3 complete"
echo ""
echo "🚀 Ready to create the remaining files?"
echo "   Run: ./create-getting-started-part2.sh"
echo ""
