# Setup Guide

Complete step-by-step instructions for getting x1Board running locally and in production.

## Table of Contents

1. [Local Development](#local-development)
2. [Production Deployment](#production-deployment)
3. [Docker Deployment](#docker-deployment)
4. [Environment Variables](#environment-variables)
5. [Troubleshooting](#troubleshooting)

## Local Development

### Prerequisites

- **Node.js** ≥ 18.0.0 ([Download](https://nodejs.org/))
- **npm** ≥ 9.0.0 (comes with Node.js)
- **Git** ([Download](https://git-scm.com/))

### Step 1: Clone the Repository

```bash
git clone https://github.com/mohnish/x1board.git
cd x1board
```

### Step 2: Install Dependencies

```bash
npm install
```

This installs dependencies for both the client and server using npm workspaces.

### Step 3: Configure Environment Variables

```bash
# Copy example env files
cp client/.env.example client/.env
cp server/.env.example server/.env
```

Edit the files as needed. For local development, the defaults should work.

### Step 4: Start Development Servers

```bash
npm run dev
```

This starts both the client and server concurrently:
- **Client**: http://localhost:5173
- **Server**: http://localhost:3001
- **WebSocket**: ws://localhost:3001

### Step 5: Open in Browser

Navigate to http://localhost:5173 and start drawing!

## Production Deployment

### Build the Client

```bash
npm run build
```

This creates an optimized production build in `client/dist/`.

### Start the Production Server

```bash
npm start
```

The server will serve the built client files and handle WebSocket connections.

## Docker Deployment

### Quick Start with Docker Compose

```bash
# Start all services (client + server + redis)
docker-compose up -d

# View logs
docker-compose logs -f

# Scale the server for high availability
docker-compose up -d --scale server=3

# Stop all services
docker-compose down
```

### Manual Docker Build

```bash
# Build client image
docker build -t x1board-client ./client

# Build server image
docker build -t x1board-server ./server

# Run client
docker run -p 80:80 x1board-client

# Run server
docker run -p 3001:3001 --env-file server/.env x1board-server
```

## Environment Variables

### Client Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `VITE_WS_URL` | `ws://localhost:3001` | WebSocket server URL |
| `VITE_API_URL` | `http://localhost:3001` | REST API base URL |

### Server Variables

| Variable | Default | Required | Description |
|----------|---------|----------|-------------|
| `PORT` | `3001` | No | Server port |
| `NODE_ENV` | `development` | No | Environment mode |
| `CLIENT_URL` | `http://localhost:5173` | No | CORS allowed origin |
| `REDIS_URL` | — | No | Redis connection string |
| `DATABASE_URL` | — | No | PostgreSQL connection string |
| `AWS_S3_BUCKET` | — | No | S3 bucket for snapshots |
| `AWS_REGION` | — | No | AWS region |
| `AWS_ACCESS_KEY_ID` | — | No | AWS access key |
| `AWS_SECRET_ACCESS_KEY` | — | No | AWS secret key |

## Troubleshooting

### Port Already in Use

```bash
# Find process using port 3001
lsof -i :3001

# Kill the process
kill -9 <PID>

# Or use a different port
PORT=3002 npm run dev:server
```

### WebSocket Connection Failed

1. Check that the server is running: `curl http://localhost:3001/health`
2. Verify `VITE_WS_URL` matches the server URL
3. Check firewall settings for port 3001

### Canvas Not Rendering

1. Ensure you're using a modern browser (Chrome ≥ 90, Firefox ≥ 88, Safari ≥ 14)
2. Check browser console for errors
3. Disable browser extensions that might interfere with Canvas

### Redis Connection Issues

If you see Redis errors but don't need persistence:

```bash
# Start without Redis
REDIS_URL= npm start
```

## Platform-Specific Notes

### macOS

Everything should work out of the box with Homebrew-installed Node.js.

### Windows

Use WSL2 for the best development experience:

```bash
# In WSL2
sudo apt update && sudo apt install -y nodejs npm redis-server
```

### Linux

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install -y nodejs npm redis-server

# Start Redis
sudo systemctl start redis-server
```
