# Architecture Overview

This document describes the high-level architecture of x1Board.

## System Design

```
┌─────────────────────────────────────────────────────────────────┐
│                         Client Layer                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────────┐ │
│  │   React UI   │  │   Zustand    │  │   HTML5 Canvas API   │ │
│  │  Components  │  │    Store     │  │     Rendering        │ │
│  └──────────────┘  └──────────────┘  └──────────────────────┘ │
│         │                 │                      │              │
│         └─────────────────┼──────────────────────┘              │
│                           │                                     │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │              Collaboration Layer (Yjs CRDT)               │   │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  │   │
│  │  │  Yjs Doc     │  │ Awareness    │  │  UndoManager │  │   │
│  │  │  (State)     │  │  (Cursors)   │  │  (History)   │  │   │
│  │  └──────────────┘  └──────────────┘  └──────────────┘  │   │
│  └──────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼ WebSocket (Socket.io)
┌─────────────────────────────────────────────────────────────────┐
│                        Server Layer                              │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────────┐ │
│  │   Express    │  │  Socket.io   │  │   Yjs WebSocket    │ │
│  │   REST API   │  │   Rooms      │  │   Provider         │ │
│  └──────────────┘  └──────────────┘  └──────────────────────┘ │
│         │                 │                      │              │
│         └─────────────────┼──────────────────────┘              │
│                           │                                     │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │                   Persistence Layer                         │   │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  │   │
│  │  │    Redis     │  │ PostgreSQL   │  │     S3       │  │   │
│  │  │  (Active)    │  │  (Metadata)  │  │ (Snapshots)  │  │   │
│  │  └──────────────┘  └──────────────┘  └──────────────┘  │   │
│  └──────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
```

## Data Flow

### Drawing a Stroke

1. User moves mouse → `pointermove` event
2. `usePointerEvents` hook calculates world coordinates
3. Points appended to `currentStroke` in Zustand store
4. `useCanvas` hook renders stroke in `requestAnimationFrame` loop
5. On `pointerup`, stroke finalized and added to `elements` array
6. Yjs CRDT encodes the update
7. WebSocket broadcasts update to all room participants
8. Other clients receive update and merge via CRDT
9. Canvas re-renders with merged state

### User Presence

1. Client sends `cursor:move` events (throttled to 30fps)
2. Server broadcasts to room via Socket.io
3. Other clients update `users` map in Zustand
4. `useCanvas` renders cursors on overlay canvas

### Persistence

1. Every 5 seconds, client saves to `localStorage`
2. Server persists room state to Redis (TTL: 1 hour)
3. On room creation, server checks Redis for existing state
4. Periodic snapshots saved to S3 for long-term storage

## CRDT Conflict Resolution

x1Board uses **Yjs** for conflict-free collaboration:

- **Y.Array** stores the ordered list of canvas elements
- **Y.Map** stores element properties (position, color, etc.)
- **Y.Text** stores text content within elements
- **Awareness** handles ephemeral state (cursors, selections)

When two users draw simultaneously:
1. Both operations create Yjs updates locally
2. Updates are exchanged via WebSocket
3. Yjs merges updates deterministically
4. No locks, no server coordination needed

## Performance Optimizations

| Technique | Implementation |
|-----------|---------------|
| **Double buffering** | Separate canvases for content and cursors |
| **Dirty rectangle** | Only redraw changed regions |
| **Throttled events** | Cursor updates at 30fps, not every mousemove |
| **Offscreen canvas** | Pre-render static elements |
| **Spatial indexing** | R-tree for hit testing (planned) |
| **Virtualization** | Only render visible elements |

## Security Model

- **Rooms are isolated** — no cross-room data leakage
- **No authentication required** for public boards
- **Optional password protection** via room settings
- **End-to-end encryption** planned for private rooms
- **Rate limiting** on WebSocket connections
- **Input sanitization** on all user-provided content
