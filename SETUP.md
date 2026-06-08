# Simulation Monitor - Setup Guide

## ✅ Project is Ready to Run!

The project has been successfully prepared with all dependencies installed and the production build created.

## Prerequisites

- ✅ Node.js v20.12.2 (Installed)
- ✅ npm v10.5.0 (Installed)
- ✅ Go v1.24.1 (Installed)

## Configuration

### 1. Configure WebSocket Server Address

Update the WebSocket URL in `src/variables/Variables.jsx` (line 585) to match your server address:

```javascript
var socket = new WebSocket("ws://" + "YOUR_IP:YOUR_PORT" + "/ws");
```

Current setting: `ws://139.169.203.141:3000/ws`

### 2. Configure Trick Server Connection

In `server.go`, you can modify the default Trick server IP and port (lines ~70-73):

```go
ip := "139.169.203.141"
port := 17000
```

## Running the Application

### Option 1: Production Mode (Recommended)

The production build is already created in the `build/` folder.

```bash
# Start the Go server (replace with your desired address:port)
go run server.go localhost:3000
```

Then open your browser and navigate to `http://localhost:3000`

### Option 2: Development Mode

For live code changes during development:

Terminal 1 - Start the React dev server:
```bash
npm start
```

Terminal 2 - Start the Go server:
```bash
go run server.go localhost:3001
```

**Note:** In development mode, you must update the WebSocket URL in `src/variables/Variables.jsx` to match your Go server port.

## Project Structure

```
nexsysSimMonitor/
├── server.go              # Go backend server with WebSocket support
├── Parsers/               # Trick variable parsers
│   ├── parseTrickSie.go
│   └── TrickVarParse.go
├── src/                   # React frontend source
│   ├── components/        # Reusable React components
│   ├── views/            # Main view components
│   ├── layouts/          # Layout components
│   └── variables/        # Configuration and WebSocket logic
├── build/                # Production build (created)
└── public/               # Static assets

```

## Available npm Scripts

- `npm start` - Start development server with hot reload
- `npm run build` - Create production build
- `npm run build-css` - Compile SCSS to CSS
- `npm test` - Run tests

## Key Features

- **Real-time Monitoring**: WebSocket-based live data from Trick simulation
- **Multiple Panels**: Dashboard, MPCV, PM, Robotics, SubSys, Cameras, Remote Operations
- **Dynamic Connection**: Switch between Trick servers without restarting
- **Concurrent Clients**: Multiple users can monitor simultaneously

## Troubleshooting

### WebSocket Connection Issues
- Ensure the Go server is running on the correct port
- Verify the WebSocket URL in `src/variables/Variables.jsx` matches your server
- Check firewall settings

### Trick Server Connection
- Verify Trick server is accessible at the configured IP:PORT
- Check network connectivity
- Review server.go logs for connection errors

### Build Issues
If you need to rebuild:
```bash
npm run build
```

## Next Steps

1. Configure your WebSocket URL in `src/variables/Variables.jsx`
2. Update Trick server connection in `server.go` if needed
3. Run the server: `go run server.go localhost:3000`
4. Access the application at `http://localhost:3000`
