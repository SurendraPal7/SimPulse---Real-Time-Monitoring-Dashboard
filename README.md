# Simulation Monitor

![](images/DashboardHome.png)

**Simulation Monitor** is a web-based real-time monitoring dashboard for NExSyS simulations. This application provides a modern, responsive interface for monitoring Trick simulation variables with WebSocket-based live updates.

## Features

- 🚀 **Real-time monitoring** via WebSocket communication
- 📊 **Multiple dashboard panels** (MPCV, PM, Robotics, SubSys, Cameras, Remote Operations)
- 🔄 **Dynamic server switching** - Connect to different Trick servers without restarting
- 👥 **Multi-client support** - Multiple users can monitor simultaneously
- ⚡ **High performance** - Go backend with concurrent client handling
- 📱 **Responsive UI** - Built with React and Bootstrap

## Tech Stack

**Backend:**
- Go 1.24+ with gorilla/websocket
- Concurrent client handling with Goroutines
- Custom Trick variable parsers

**Frontend:**
- React 16.2 with React Bootstrap
- WebSocket client for real-time data
- Chartist for data visualization
- SASS for styling

## Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** (v20+) and npm - [Download](https://nodejs.org/)
- **Go** (v1.24+) - [Download](https://golang.org/dl/)
- **Git** (for cloning)

## Quick Start

### 1. Installation

```bash
# Install Node.js dependencies
npm install

# Install Go dependencies (automatic on first run)
go mod tidy
```

### 2. Configuration

The application is pre-configured for local development with these defaults:
- **Server Address**: `localhost:3000`
- **WebSocket URL**: `ws://localhost:3000/ws`
- **Trick Server**: `139.169.203.141:17000`

To change the WebSocket URL, edit `src/variables/Variables.jsx` (line ~587) and rebuild.

### 3. Build & Run

**Option A: Production Mode (Recommended)**
```bash
# Build the React app
npm run build

# Start the server (Windows)
run.bat

# Or manually
go run server.go localhost:3000
```

**Option B: Development Mode**
```bash
# Terminal 1 - Start React dev server with hot reload
npm start

# Terminal 2 - Start Go server
go run server.go localhost:3001
```

### 4. Access the Application

Open your browser and navigate to:
```
http://localhost:3000
```

## Running the Application

### Simple Startup (Windows)
```bash
run.bat
```

### Custom Port
```bash
run.bat localhost:8080
```

### Manual Startup
```bash
go run server.go localhost:3000
```

Or build an executable:
```bash
go build -o SimMonitor.exe server.go
./SimMonitor.exe localhost:3000
```

## Configuration

### WebSocket Configuration

Edit `src/variables/Variables.jsx` (line ~587):
```javascript
var socket = new WebSocket("ws://" + "localhost:3000" + "/ws");
```

After changing, rebuild:
```bash
npm run build
```

### Trick Server Configuration

Edit `server.go` (lines ~70-73):
```go
ip := "139.169.203.141"
port := 17000
```

You can also connect to different Trick servers at runtime through the Dashboard panel.

## Available Scripts

- `npm start` - Start development server with hot reload
- `npm run build` - Create production build
- `npm run build-css` - Compile SCSS to CSS
- `npm test` - Run tests

## Documentation

- 📖 **[QUICK_START.md](QUICK_START.md)** - Get started in 3 steps
- 📖 **[SETUP.md](SETUP.md)** - Detailed setup and configuration
- 📖 **[TROUBLESHOOTING.md](TROUBLESHOOTING.md)** - Common issues and solutions
- 📖 **[PROJECT_STATUS.md](PROJECT_STATUS.md)** - Current project status

### Project Directory Structure
```
nexsysSimMonitor
├── README.md
├── package.json
├── server.go
├── Parsers
│   ├── parseTrickSie.go
│   └── TrickVarParse.go
├── public
│   ├── apple-icon.png
│   ├── favicon.ico
│   ├── index.html
│   └── manifest.json
└── src
    ├── index.js
    ├── assets
    │   ├── css
    │   ├── fonts
    │   ├── img
    │   │   └── faces
    │   └── sass
    │       ├── lbd
    │       │   └── mixins
    │       ├── light-bootstrap-dashboard.css
    │       └── light-bootstrap-dashboard.scss
    ├── components
    │   ├── Card
    │   │   └── Card.jsx
    │   ├── CustomButton
    │   │   └── CustomButton.jsx
    │   ├── CustomCheckbox
    │   │   └── CustomCheckbox.jsx
    │   ├── CustomRadio
    │   │   └── CustomRadio.jsx
    │   ├── Footer
    │   │   └── Footer.jsx
    │   ├── FormInputs
    │   │   └── FormInputs.jsx
    │   ├── Header
    │   │   ├── Header.jsx
    │   │   └── HeaderLinks.jsx
    │   ├── Sidebar
    │   │   └── Sidebar.jsx
    │   ├── StatsCard
    │   │   └── StatsCard.jsx
    │   ├── Tasks
    │   │   └── Tasks.jsx
    │   └── UserCard
    │       └── UserCard.jsx
    ├── layouts
    │   └── Dashboard
    │       └── Dashboard.jsx
    ├── routes
    │   ├── dashboard.jsx
    │   └── index.jsx
    ├── variables
    │   ├── S_sie.resource
    │   ├── Sockets.jsx
    │   ├── Variables.jsx
    │   └── trick
    │       ├── vars_displayed.xml
    │       └── displays
    └── views
        ├── CamsLights
        │   └── CamsLights.jsx
        ├── Dashboard
        │   └── Dashboard.jsx
        ├── MPCV
        │   └── MPCV.jsx
        ├── PM
        │   └── PM.jsx
        ├── RemoteOperations
        │   └── RemoteOperations.jsx
        ├── Robotics
        │   └── Robotics.jsx
        ├── SubSys
        │   └── SubSys.jsx
        └── User
            └── User.jsx
```
## Architecture

### Backend (Go)
The Go server handles:
- WebSocket connections with multiple concurrent clients
- Communication with Trick simulation server
- Real-time variable parsing and broadcasting
- Connection management with Goroutines and Mutex locks

### Frontend (React)
The React application provides:
- Responsive dashboard interface
- Real-time data visualization
- Multiple monitoring panels
- WebSocket client communication

### Data Flow
```
Trick Server → Go Backend → WebSocket → React Frontend → User
```

## Monitoring Panels

- **Dashboard** - Overview and server connection management
- **MPCV** - Multi-Purpose Crew Vehicle monitoring
- **PM** - Propulsion Module data
- **Robotics** - Robotic systems status
- **SubSys** - Subsystems monitoring
- **Cameras/Lights** - Visual system controls
- **Remote Operations** - Remote operation interfaces

## Troubleshooting

### Common Issues

**Server won't start:**
- Verify Go is installed: `go version`
- Check port availability
- Review server logs for errors

**WebSocket connection failed:**
- Ensure server address matches in `Variables.jsx`
- Rebuild after changes: `npm run build`
- Check browser console for errors

**Build errors:**
- Clear node_modules: `rm -rf node_modules`
- Reinstall: `npm install`
- Try: `npm run build-css` then `npm run build`

**Can't connect to Trick server:**
- Verify Trick server is running
- Check IP/port configuration in `server.go`
- Use Dashboard to try different server addresses

For detailed troubleshooting, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md)

## Development

### Project Structure
```
nexsysSimMonitor/
├── server.go                # Go backend server
├── go.mod                   # Go dependencies
├── Parsers/                 # Trick variable parsers
│   ├── parseTrickSie.go
│   └── TrickVarParse.go
├── src/                     # React source
│   ├── components/          # Reusable components
│   ├── views/              # Main view components
│   ├── layouts/            # Layout components
│   ├── variables/          # Config & WebSocket
│   └── assets/             # Styles, images, fonts
├── build/                   # Production build
├── public/                  # Static files
└── package.json            # Node dependencies
```

### Building for Production

```bash
# Build optimized React app
npm run build

# Build Go executable
go build -o SimMonitor.exe server.go

# Deploy build/ folder and executable
```

### Development Workflow

1. Make changes to React components in `src/`
2. Run `npm start` for hot reload development
3. For backend changes, restart `go run server.go`
4. Build for production when ready: `npm run build`

## Contributing

When contributing:
1. Test both development and production builds
2. Verify WebSocket connections work
3. Check all monitoring panels display correctly
4. Test with multiple concurrent clients
5. Update documentation if needed

## Performance

- **Production build**: ~137KB JS (gzipped)
- **Concurrent clients**: Handled by Go Goroutines
- **WebSocket**: Low-latency real-time updates
- **Optimized**: Minified and compressed assets

## Requirements

- **Operating System**: Windows, Linux, or macOS
- **Node.js**: v20+ 
- **Go**: v1.24+
- **Browser**: Modern browser with WebSocket support (Chrome, Firefox, Edge, Safari)
- **Network**: Access to Trick simulation server
- **RAM**: Minimum 4GB recommended

## License

This project was developed for NASA NExSyS simulations.

## Resources

### Go (Backend)
- Homepage: <https://golang.org/>
- Tutorial: <https://tour.golang.org/list>
- Go by Example: <https://gobyexample.com/>
- Concurrency: <https://tour.golang.org/concurrency/11>

### React (Frontend)
- Homepage: <https://reactjs.org/>
- Getting Started: <https://reactjs.org/docs/getting-started.html>
- React Bootstrap: <https://react-bootstrap.github.io/>

### WebSocket
- gorilla/websocket: <https://github.com/gorilla/websocket>
- WebSocket API: <https://developer.mozilla.org/en-US/docs/Web/API/WebSocket>

## Support

For questions or issues, refer to the documentation or open an issue in the project repository.

---

**Status**: ✅ Ready to Run  
**Version**: 1.2.0  
**Last Updated**: 2026

