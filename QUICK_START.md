# Quick Start Guide

## 🚀 Start the Application (3 Simple Steps)

### Step 1: Configure WebSocket URL (Optional)

If you want to use a different address than `localhost:3000`, update line 585 in:
- File: `src/variables/Variables.jsx`
- Change: `var socket = new WebSocket("ws://" + "localhost:3000" + "/ws");`

### Step 2: Rebuild (Only if you changed the WebSocket URL)

```bash
npm run build
```

### Step 3: Start the Server

#### Windows:
```bash
start-server.bat
```

Or with custom address:
```bash
start-server.bat localhost:8080
```

#### Manual:
```bash
go run server.go localhost:3000
```

### Step 4: Access the Application

Open your browser and go to:
```
http://localhost:3000
```

## 📋 Default Configuration

- **Server Address**: localhost:3000
- **Trick Server IP**: 139.169.203.141
- **Trick Server Port**: 17000

## 🔧 Change Trick Server at Runtime

You can connect to different Trick servers through the Dashboard panel without restarting the application.

## 📖 For More Details

See [SETUP.md](SETUP.md) for comprehensive documentation.
