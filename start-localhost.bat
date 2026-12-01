@echo off
setlocal
cd /d "%~dp0"
set PORT=3000
set URL=http://localhost:%PORT%/

echo ============================================================
echo   SPELL IT! - Eclipse of the Void (Local Server)
echo   Serving: %CD%
echo   URL:     %URL%
echo   Press Ctrl+C in this window to stop the server.
echo ============================================================

where node >nul 2>&1
if %errorlevel%==0 (
  echo [OK] Starting persistent Node.js server on %URL% ...
  start "" "%URL%"
  node -e "const h=require('http'),f=require('fs'),p=require('path');const m={'.html':'text/html; charset=utf-8','.js':'text/javascript','.css':'text/css','.svg':'image/svg+xml'};h.createServer((req,res)=>{const u=(req.url||'/').split('?')[0];const fp=path.join(process.cwd(),u==='/'?'index.html':u);if(f.existsSync(fp)&&f.statSync(fp).isFile()){res.writeHead(200,{'Content-Type':m[p.extname(fp)]||'application/octet-stream','Cache-Control':'no-store'});f.createReadStream(fp).pipe(res);}else{res.writeHead(404);res.end('Not Found');}}).listen(%PORT%,'127.0.0.1',()=>console.log('Listening on http://localhost:%PORT%/'));"
  goto :eof
)

where python >nul 2>&1
if %errorlevel%==0 (
  echo [OK] Starting persistent Python HTTP server on %URL% ...
  start "" "%URL%"
  python -m http.server %PORT% --bind 127.0.0.1
  goto :eof
)

where py >nul 2>&1
if %errorlevel%==0 (
  echo [OK] Starting persistent Python HTTP server on %URL% ...
  start "" "%URL%"
  py -m http.server %PORT% --bind 127.0.0.1
  goto :eof
)

echo [INFO] Neither Node.js nor Python was found. Opening index.html directly via file:// ...
start "" "%CD%\index.html"
endlocal
