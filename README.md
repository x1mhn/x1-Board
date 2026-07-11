<div align="center">

<img src="https://raw.githubusercontent.com/mohnish/x1board/main/assets/logo.svg" width="120" height="120" alt="x1Board Logo">

# x1Board

**Real-time collaborative whiteboard — Excalidraw meets Figma-lite**

[![TypeScript](https://img.shields.io/badge/TypeScript-5.3-blue?logo=typescript)](https://www.typescriptlang.org/)
[![React](https://img.shields.io/badge/React-18-61DAFB?logo=react)](https://react.dev/)
[![Vite](https://img.shields.io/badge/Vite-5-646CFF?logo=vite)](https://vitejs.dev/)
[![Socket.io](https://img.shields.io/badge/Socket.io-4-010101?logo=socket.io)](https://socket.io/)
[![Yjs](https://img.shields.io/badge/Yjs-CRDT-green)](https://docs.yjs.dev/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[Demo](https://x1board.vercel.app) · [Documentation](https://docs.x1board.dev) · [Report Bug](https://github.com/mohnish/x1board/issues)

</div>

---

## What is x1Board?

x1Board is a real-time collaborative whiteboard built for teams who think visually. Draw diagrams, brainstorm ideas, and collaborate on an infinite canvas with sub-100ms sync latency.

### Why x1Board?

- **Lightning fast** — 60fps canvas rendering with 500+ strokes
- **Truly collaborative** — CRDT-based conflict resolution, no "locked" elements
- **Privacy first** — End-to-end encrypted rooms, no data mining
- **Works everywhere** — Desktop, tablet, mobile. Offline support included.
- **Self-hostable** — One command to deploy your own instance

## Features

| Feature | Status | Notes |
|---------|--------|-------|
| Infinite Canvas | ✅ | Pan, zoom, pinch-to-zoom |
| Drawing Tools | ✅ | Pen, line, arrow, rectangle, circle, text, sticky notes |
| Real-Time Sync | ✅ | Yjs CRDT + WebSocket, <50ms latency |
| User Presence | ✅ | Live cursors with names and colors |
| Undo/Redo | ✅ | Per-action history, 50-step buffer |
| Export | ✅ | PNG, SVG, JSON |
| Dark/Light Mode | ✅ | System-aware, manual toggle |
| Selection & Transform | ✅ | Multi-select, drag, bring to front/back |
| Grid & Snap | ✅ | Dot grid, line grid, optional snap |
| Laser Pointer | ✅ | Temporary highlights for presentations |
| Rooms | ✅ | Shareable URLs (`/room/abc123`) |
| Offline Support | 🚧 | LocalStorage + sync queue |
| Version History | 🚧 | Time-travel slider |
| Comments | 🚧 | Threaded annotations |
| AI Assistant | 🚧 | `/generate flowchart` |

## Quick Start

### Prerequisites

- [Node.js](https://nodejs.org/) ≥ 18.0.0
- [npm](https://www.npmjs.com/) ≥ 9.0.0
- [Redis](https://redis.io/) (optional, for production persistence)

### Installation

```bash
# Clone the repository
git clone https://github.com/mohnish/x1board.git
cd x1board

# Install dependencies (uses npm workspaces)
npm install

# Start development servers
npm run dev
```

The client will be available at **`http://localhost:5173`** and the server at **`http://localhost:3001`**.

### Production Deployment

```bash
# Build the client
npm run build

# Start the production server
npm start
```

Or use Docker:

```bash
# Start everything (client + server + redis)
docker-compose up -d

# Scale the server for high availability
docker-compose up -d --scale server=3
```

## Architecture

```
┌─────────────────────────────────────────────────────────┐
│                      Client (React)                       │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌─────────┐  │
│  │ Toolbar  │  │ Canvas   │  │ Zustand  │  │ Yjs     │  │
│  │          │  │ (HTML5)  │  │ Store    │  │ CRDT    │  │
│  └──────────┘  └──────────┘  └──────────┘  └─────────┘  │
└─────────────────────────────────────────────────────────┘
                           │
                           ▼ WebSocket
┌─────────────────────────────────────────────────────────┐
│                     Server (Node.js)                      │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌─────────┐  │
│  │ Express  │  │ Socket.io│  │ Yjs      │  │ Redis   │  │
│  │          │  │ Rooms    │  │ CRDT     │  │ Cache   │  │
│  └──────────┘  └──────────┘  └──────────┘  └─────────┘  │
└─────────────────────────────────────────────────────────┘
```

## Keyboard Shortcuts

| Key | Action | Key | Action |
|-----|--------|-----|--------|
| `P` | Pen | `V` | Select / Move |
| `L` | Line | `G` | Toggle Grid |
| `A` | Arrow | `Space` | Pan Canvas |
| `R` | Rectangle | `Ctrl+Z` | Undo |
| `C` | Circle | `Ctrl+Shift+Z` | Redo |
| `T` | Text | `Delete` | Delete Selected |
| `N` | Sticky Note | `Ctrl+C/V` | Copy / Paste |
| `E` | Eraser | `Ctrl+Scroll` | Zoom |
| `Z` | Laser Pointer | `H` | Show Help |

## Tech Stack

| Layer | Technology |
|-------|-----------|
| **Frontend** | React 18, TypeScript, Vite, Tailwind CSS |
| **Canvas** | HTML5 Canvas API, perfect-freehand |
| **State** | Zustand (client), Yjs CRDT (collaboration) |
| **Real-time** | Socket.io, y-websocket |
| **Backend** | Node.js, Express, Socket.io |
| **Storage** | Redis (active rooms), PostgreSQL/S3 (snapshots) |
| **Deployment** | Docker, Vercel, Railway |

## Environment Variables

### Client (`client/.env`)

```env
VITE_WS_URL=ws://localhost:3001
VITE_API_URL=http://localhost:3001
```

### Server (`server/.env`)

```env
PORT=3001
NODE_ENV=development
CLIENT_URL=http://localhost:5173
REDIS_URL=redis://localhost:6379
DATABASE_URL=postgresql://user:pass@localhost:5432/x1board
AWS_S3_BUCKET=x1board-snapshots
AWS_REGION=us-east-1
```

## API Reference

### REST Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/health` | Health check |
| `GET` | `/api/rooms/:roomId` | Get room metadata |

### WebSocket Events

| Event | Direction | Payload |
|-------|-----------|---------|
| `room:join` | Client → Server | `{ roomId, user }` |
| `room:leave` | Client → Server | `{ roomId }` |
| `cursor:move` | Client → Server | `{ roomId, x, y }` |
| `element:add` | Client → Server | `{ roomId, element }` |
| `user:joined` | Server → Client | `{ id, name, color }` |
| `cursor:update` | Server → Client | `{ socketId, x, y }` |
| `element:added` | Server → Client | `CanvasElement` |
| `yjs:sync` | Bidirectional | `Uint8Array` |

## Contributing

We welcome contributions! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

```bash
# Fork and clone
git clone https://github.com/yourusername/x1board.git

# Create a feature branch
git checkout -b feat/amazing-feature

# Make changes and commit
git commit -m "feat: add amazing feature"

# Push and open a PR
git push origin feat/amazing-feature
```

## Roadmap

- [ ] **Offline Support** — Draw offline, sync when reconnected
- [ ] **Version History** — Time-travel slider to rewind board state
- [ ] **Comments** — Threaded annotations pinned to canvas areas
- [ ] **AI Assistant** — `/generate flowchart` for instant diagrams
- [ ] **Mobile App** — React Native wrapper
- [ ] **Plugin System** — Third-party tool integration

## License

Distributed under the MIT License. See [LICENSE](LICENSE) for details.

## Acknowledgments

- [Excalidraw](https://excalidraw.com/) — Inspiration for the hand-drawn aesthetic
- [Figma](https://figma.com/) — Inspiration for collaborative features
- [Yjs](https://docs.yjs.dev/) — CRDT implementation
- [perfect-freehand](https://github.com/steveruizok/perfect-freehand) — Smooth stroke algorithm

---

<div align="center">

Made with ❤️ by the x1Board team

[⭐ Star us on GitHub](https://github.com/mohnish/x1board) · [🐦 Follow on Twitter](https://twitter.com/x1board)

</div>
