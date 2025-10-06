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
