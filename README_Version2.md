# P2P Art Exchange

Monorepo for P2P Art Exchange — a peer-to-peer platform to share and exchange artwork directly between users using libp2p/IPFS and WebRTC.

Structure
- packages/server: optional relay/index API, metadata indexing, webhooks
- packages/webapp: React + Vite frontend for browsing, uploading and establishing P2P connections
- packages/peer: shared TypeScript helpers for peer creation, discovery, and messaging

Quick start (requires pnpm)
1. pnpm install
2. pnpm --filter ... to run package commands:
   - pnpm --filter @stopgrits/p2p-art-web dev
   - pnpm --filter @stopgrits/p2p-art-server dev

Design decisions
- Monorepo (pnpm workspaces) so client/server/peer share types and code easily.
- TypeScript for safety and DX.
- Use IPFS/libp2p for content-addressed storage and P2P networking; simple-peer for browser WebRTC fallback.
- Vite + React for fast dev on the frontend.

Next steps
- Add CI (GitHub Actions) to run tests, linting and builds.
- Add auth (e.g., wallet-based or OIDC) depending on marketplace needs.
- Design a metadata schema for artwork (IPFS CID, title, author, price, provenance).``json name=package.json { "name": "p2p-art-exchange", "version": "0.1.0", "private": true, "description": "Monorepo for P2P Art Exchange (server, web client, peer library)", "author": "Stopgrits", "license": "MIT", "engines": { "node": ">=18" }, "packageManager": "pnpm@8", "workspaces": [ "packages/*" ], "scripts": { "bootstrap": "pnpm -w install", "build": "pnpm -w run build", "dev": "pnpm -w run dev", "lint": "pnpm -w run lint", "test": "pnpm -w run test", "format": "pnpm -w run format", "clean": "pnpm -w run clean" }, "devDependencies": { "typescript": "^5.3.0", "eslint": "^8.47.0", "prettier": "^2.8.8", "husky": "^8.0.3", "lint-staged": "^14.0.0" } }

Code

``json name=packages/server/package.json
{
  "name": "@stopgrits/p2p-art-server",
  "version": "0.1.0",
  "private": true,
  "description": "Server-side components and helper endpoints for P2P Art Exchange",
  "main": "dist/index.js",
  "types": "dist/index.d.ts",
  "type": "module",
  "scripts": {
    "build": "tsc -b",
    "dev": "ts-node-esm --transpile-only src/dev-server.ts",
    "start": "node --enable-source-maps dist/index.js",
    "lint": "eslint 'src/**/*.{ts,tsx}' --fix",
    "test": "vitest run",
    "clean": "rimraf dist"
  },
  "dependencies": {
    "express": "^4.18.2",
    "cors": "^2.8.5",
    "ipfs-core": "^0.18.0",
    "libp2p": "^0.42.0",
    "ws": "^8.13.0",
    "nanoid": "^4.0.0"
  },
  "devDependencies": {
    "ts-node-esm": "^2.1.0",
    "rimraf": "^5.0.0",
    "vitest": "^1.4.3"
  }
}
``json name=packages/webapp/package.json { "name": "@stopgrits/p2p-art-web", "version": "0.1.0", "private": true, "description": "Web client for P2P Art Exchange (React + Vite)", "type": "module", "scripts": { "dev": "vite", "build": "vite build", "preview": "vite preview --port 5173", "lint": "eslint 'src/**/*.{ts,tsx}' --fix", "test": "vitest", "clean": "rimraf dist" }, "dependencies": { "react": "^18.3.0", "react-dom": "^18.3.0", "simple-peer": "^9.13.0", "ipfs-http-client": "^60.1.0", "@libp2p/webrtc": "^0.36.0" }, "devDependencies": { "vite": "^5.1.0", "typescript": "^5.3.0", "eslint": "^8.47.0", "vitest": "^1.4.3" } }

Code

``json name=packages/peer/package.json
{
  "name": "@stopgrits/p2p-art-peer",
  "version": "0.1.0",
  "private": true,
  "description": "P2P helper library: libp2p/ipfs wrappers, peer discovery and messaging primitives",
  "main": "dist/index.js",
  "types": "dist/index.d.ts",
  "type": "module",
  "scripts": {
    "build": "tsc -b",
    "dev": "ts-node-esm --transpile-only src/index.ts",
    "lint": "eslint 'src/**/*.{ts,tsx}' --fix",
    "test": "vitest",
    "clean": "rimraf dist"
  },
  "dependencies": {
    "ipfs-core": "^0.18.0",
    "libp2p": "^0.42.0",
    "it-stream-types": "^4.0.0"
  },
  "devDependencies": {
    "ts-node-esm": "^2.1.0",
    "rimraf": "^5.0.0",
    "vitest": "^1.4.3"
  }
}

README.md
# P2P Art Exchange

Monorepo for P2P Art Exchange — a peer-to-peer platform to share and exchange artwork directly between users using libp2p/IPFS and WebRTC.

Structure
- packages/server: optional relay/index API, metadata indexing, webhooks
``json name=tsconfig.base.json { "compilerOptions": { "target": "ES2022", "module": "ES2022", "moduleResolution": "Node", "lib": ["ES2022", "DOM"], "strict": true, "esModuleInterop": true, "skipLibCheck": true, "declaration": true, "sourceMap": true, "outDir": "dist", "resolveJsonModule": true, "forceConsistentCasingInFileNames": true }, "include": [], "references": [] }

Code

``json name=.eslintrc.json
{
  "root": true,
  "env": {
    "es2022": true,
    "node": true,
    "browser": true
  },
  "extends": ["eslint:recommended", "plugin:@typescript-eslint/recommended", "prettier"],
  "parser": "@typescript-eslint/parser",
  "plugins": ["@typescript-eslint"],
  "overrides": [
    {
      "files": ["*.ts", "*.tsx"],
      "rules": {}
    }
  ]
}
``json name=.prettierrc { "semi": true, "singleQuote": true, "printWidth": 100, "tabWidth": 2, "trailingComma": "all" }

Code

``markdown name=CONTRIBUTING.md