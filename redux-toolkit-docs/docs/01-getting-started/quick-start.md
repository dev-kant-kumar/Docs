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
