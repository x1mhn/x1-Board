# Contributing to x1Board

Thank you for your interest in contributing! Here's how to get started.

## Development Setup

```bash
# Clone the repo
git clone https://github.com/yourusername/x1board.git
cd x1board

# Install dependencies
npm install

# Start dev servers
npm run dev
```

## Project Structure

```
x1board/
├── client/          # React + Vite frontend
│   ├── src/
│   │   ├── components/   # React components
│   │   ├── hooks/        # Custom hooks
│   │   ├── stores/       # Zustand state
│   │   ├── types/        # TypeScript types
│   │   └── utils/        # Utilities
│   └── public/
├── server/          # Node.js + Socket.io backend
│   └── src/
│       ├── index.ts      # Entry point
│       ├── room.ts       # Room management
│       ├── crdt.ts       # Yjs CRDT sync
│       └── persistence.ts # Redis/DB persistence
```

## Coding Standards

- **TypeScript**: Strict mode enabled. No `any` types.
- **ESLint**: Run `npm run lint` before committing.
- **Components**: Use functional components with hooks.
- **State**: Use Zustand for global state, React state for local.
- **Canvas**: Use `requestAnimationFrame` for rendering loops.

## Commit Messages

Follow conventional commits:

```
feat: add laser pointer tool
fix: resolve zoom jitter on mobile
docs: update API documentation
refactor: simplify canvas rendering
```

## Pull Request Process

1. Fork the repository
2. Create a feature branch (`git checkout -b feat/amazing-feature`)
3. Make your changes
4. Run tests and linting
5. Submit a PR with a clear description

## Reporting Issues

- Use GitHub Issues
- Include browser version and OS
- Provide steps to reproduce
- Attach screenshots if applicable
