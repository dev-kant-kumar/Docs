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
