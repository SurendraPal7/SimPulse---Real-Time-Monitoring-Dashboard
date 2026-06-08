# Troubleshooting Guide

## Common Issues and Solutions

### 1. Server Won't Start

#### Error: "go: command not found" or "Go is not installed"
**Solution:**
- Install Go from https://golang.org/dl/
- Add Go to your system PATH
- Restart terminal after installation
- Verify with: `go version`

#### Error: "Cannot find module 'github.com/gorilla/websocket'"
**Solution:**
```bash
go mod tidy
```

#### Error: "Build directory not found"
**Solution:**
```bash
npm run build
```

#### Error: "Address already in use"
**Solution:**
- Port 3000 is already in use
- Try a different port:
  ```bash
  go run server.go localhost:3001
  ```
- Or find and kill the process using port 3000

### 2. WebSocket Connection Issues

#### Symptom: "WebSocket connection failed" in browser console
**Solutions:**

1. **Verify server is running**
   - Check terminal for "http server started on localhost:3000"

2. **Check WebSocket URL matches server address**
   - File: `src/variables/Variables.jsx` (line ~587)
   - Should match your server address
   - If changed, rebuild: `npm run build`

3. **Firewall blocking connection**
   - Allow Node.js and Go through Windows Firewall
   - Check antivirus settings

4. **Browser cache issues**
   - Hard refresh: Ctrl+F5
   - Clear browser cache
   - Try incognito mode

### 3. Build Errors

#### Error: "npm install fails" or "node-sass build failed"
**Already Fixed!** This project now uses `sass` instead of deprecated `node-sass`.

If you still see issues:
```bash
# Clear node_modules and reinstall
rm -rf node_modules
npm install
```

#### Error: "npm run build fails"
**Solutions:**
```bash
# Try cleaning first
npm run build-css
npm run build
```

### 4. Trick Server Connection Issues

#### Symptom: "Can't connect to Trick server" in server logs
**Solutions:**

1. **Verify Trick server is running**
   - Check IP: 139.169.203.141
   - Check Port: 17000

2. **Network connectivity**
   - Ping the Trick server: `ping 139.169.203.141`
   - Check firewall rules

3. **Update server configuration**
   - Edit `server.go` lines ~70-73:
   ```go
   ip := "YOUR_TRICK_SERVER_IP"
   port := YOUR_TRICK_SERVER_PORT
   ```
   - Rebuild: `go run server.go localhost:3000`

4. **Use runtime connection**
   - You can connect to different Trick servers through the Dashboard
   - No restart required

### 5. Frontend Display Issues

#### Symptom: Blank page or "Cannot GET /"
**Solutions:**

1. **Build not found**
   ```bash
   npm run build
   ```

2. **Wrong server address**
   - Check browser URL matches server address
   - Default: http://localhost:3000

3. **JavaScript errors**
   - Open browser console (F12)
   - Check for specific error messages

#### Symptom: No data updating
**Solutions:**

1. **WebSocket not connected**
   - Check browser console for WebSocket errors
   - Verify server logs show "New client"

2. **Trick server not connected**
   - Check server logs for "Connected to Trick server"
   - Try connecting through Dashboard

### 6. Development Mode Issues

#### Symptom: "npm start" opens wrong port
**Solution:**
- React dev server runs on port 3000 by default
- Update REACT_APP_WS_URL or use different ports:
  ```bash
  # Terminal 1
  npm start  # Runs on 3000
  
  # Terminal 2
  go run server.go localhost:3001  # Use different port
  ```
- Update Variables.jsx to point to localhost:3001

### 7. Performance Issues

#### Symptom: Slow or laggy interface
**Solutions:**

1. **Use production build**
   ```bash
   npm run build
   go run server.go localhost:3000
   ```

2. **Check network latency**
   - High latency to Trick server affects performance
   - Monitor network connection

3. **Too many clients**
   - Each client creates a new Goroutine
   - Monitor server resource usage

### 8. Go Build Issues

#### Error: "Cannot find package"
**Solution:**
```bash
go mod tidy
go get github.com/gorilla/websocket
```

#### Error: "Import path error"
**Already Fixed!** Server.go now uses proper module imports.

### 9. Browser Compatibility

#### Symptom: Application doesn't work in browser
**Requirements:**
- Modern browser with WebSocket support
- Chrome, Firefox, Edge, Safari (recent versions)
- JavaScript enabled
- Cookies and local storage enabled

**Not Supported:**
- Internet Explorer
- Very old browser versions

### 10. Permission Issues

#### Error: "EPERM: operation not permitted"
**Solutions (Windows):**
1. Run terminal as Administrator
2. Close any programs that might lock files
3. Disable antivirus temporarily
4. Check file permissions

## Debug Mode

### Enable Verbose Logging

**Go Server:**
Add logging in server.go:
```go
log.Printf("Debug: Variable %v, Value %v", variable, value)
```

**Browser Console:**
- Open DevTools (F12)
- Check Console tab for errors
- Check Network tab for WebSocket traffic

## Getting Help

If none of these solutions work:

1. **Check the logs**
   - Server terminal output
   - Browser console (F12)

2. **Verify setup**
   - Review SETUP.md
   - Check PROJECT_STATUS.md

3. **Check documentation**
   - Refer to README.md for overview
   - Review QUICK_START.md for basic setup

## Quick Diagnostic Checklist

- [ ] Go installed and in PATH?
- [ ] Node.js and npm installed?
- [ ] Dependencies installed? (`npm install`)
- [ ] Build folder exists? (`npm run build`)
- [ ] Server starts without errors?
- [ ] Browser can access http://localhost:3000?
- [ ] WebSocket URL matches server address?
- [ ] Trick server IP/port correct?
- [ ] Firewall allows connections?
- [ ] No port conflicts?

## Reset Everything

If all else fails, start fresh:

```bash
# 1. Clean node modules
rm -rf node_modules package-lock.json

# 2. Reinstall dependencies
npm install

# 3. Rebuild
npm run build

# 4. Clean Go cache
go clean -cache -modcache -i -r

# 5. Reinstall Go modules
go mod tidy

# 6. Try running again
go run server.go localhost:3000
```
