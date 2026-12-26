param(
    [Parameter(Position = 0)]
    [int]$Port = 8000,
    [switch]$NoOpen
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Push-Location $root

try {
    $url = "http://localhost:$Port/"
    Write-Host "Starting local preview for Courser Chinese Restaurant..." -ForegroundColor Cyan
    Write-Host "URL: $url" -ForegroundColor Green
    Write-Host "Press Ctrl+C to stop the server.`n" -ForegroundColor DarkGray

    if (-not $NoOpen) {
        Start-Job -ScriptBlock {
            param($target)
            Start-Sleep -Milliseconds 600
            Start-Process $target
        } -ArgumentList $url | Out-Null
    }

    if (Get-Command python -ErrorAction SilentlyContinue) {
        python -m http.server $Port --bind 127.0.0.1
    } elseif (Get-Command py -ErrorAction SilentlyContinue) {
        py -m http.server $Port --bind 127.0.0.1
    } elseif (Get-Command node -ErrorAction SilentlyContinue) {
        $serverJs = @'
const http = require('http'), fs = require('fs'), path = require('path');
const port = Number(process.argv[1]) || 8000;
const root = process.cwd();
const types = { '.html':'text/html; charset=utf-8', '.jpg':'image/jpeg', '.jpeg':'image/jpeg', '.png':'image/png', '.svg':'image/svg+xml', '.css':'text/css; charset=utf-8', '.js':'application/javascript; charset=utf-8' };
http.createServer((req, res) => {
  const rel = decodeURIComponent((req.url || '/').split('?')[0]).replace(/^\/+/, '') || 'index.html';
  const full = path.resolve(root, rel);
  if (!full.startsWith(root)) { res.writeHead(403); return res.end('Forbidden'); }
  fs.readFile(full, (err, data) => {
    if (err) { res.writeHead(404); return res.end('Not found'); }
    res.writeHead(200, { 'Content-Type': types[path.extname(full).toLowerCase()] || 'application/octet-stream', 'Cache-Control': 'no-cache' });
    res.end(data);
  });
}).listen(port, '127.0.0.1');
'@
        node -e $serverJs $Port
    } else {
        throw "Neither Python nor Node.js was found. Install Python or Node.js to run the local preview server."
    }
}
finally {
    Pop-Location
}
