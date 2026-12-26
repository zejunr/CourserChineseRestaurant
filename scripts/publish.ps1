param(
    [Parameter(Position = 0)]
    [string]$Message = "",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
Push-Location (Split-Path -Parent $PSScriptRoot)

try {
    # Ensure we are inside a git repository
    $branch = (git rev-parse --abbrev-ref HEAD 2>$null).Trim()
    if (-not $branch -or $branch -eq "HEAD") {
        throw "Not on a git branch. Checkout 'main' before publishing."
    }
    if ($branch -ne "main") {
        Write-Warning "Current branch is '$branch' (expected 'main')."
    }

    # Quick validation of index.html scripts and story images if Node.js is available
    if (Get-Command node -ErrorAction SilentlyContinue) {
        Write-Host "Validating index.html..." -ForegroundColor Cyan
        $checkScript = @'
const fs = require('fs');
const html = fs.readFileSync('index.html', 'utf8');
const scripts = [...html.matchAll(/<script>([\s\S]*?)<\/script>/g)];
scripts.forEach((m, i) => { new Function(m[1]); });
const { storyPhotos } = new Function(scripts[0][1] + '; return { storyPhotos };')();
for (const p of storyPhotos) {
  if (!fs.existsSync(p.src)) {
    throw new Error('Missing story photo: ' + p.src);
  }
}
console.log('OK: scripts valid, ' + storyPhotos.length + ' story photos verified.');
'@
        $checkScript | node
        if ($LASTEXITCODE -ne 0) {
            throw "Validation failed. Fix errors in index.html before publishing."
        }
    }

    # Ensure .nojekyll exists so GitHub Pages serves static files directly
    if (-not (Test-Path ".nojekyll")) {
        New-Item -ItemType File -Path ".nojekyll" -Force | Out-Null
    }

    # Derive live GitHub Pages URL from origin remote
    $remoteUrl = (git remote get-url origin 2>$null).Trim()
    $pagesUrl = ""
    $settingsUrl = ""
    if ($remoteUrl -match 'github\.com[:/]([^/]+)/([^/.]+?)(?:\.git)?$') {
        $owner = $Matches[1]
        $repo = $Matches[2]
        $pagesUrl = "https://$($owner.ToLower()).github.io/$repo/"
        $settingsUrl = "https://github.com/$owner/$repo/settings/pages"
    }

    $status = git status --porcelain
    if ($status) {
        Write-Host "`nChanges to publish:" -ForegroundColor Cyan
        git status --short
        if (-not $Message) {
            $Message = "Publish site update ($(Get-Date -Format 'yyyy-MM-dd HH:mm'))"
        }
        if ($DryRun) {
            Write-Host "`n[DryRun] Would commit with message: $Message" -ForegroundColor Yellow
            Write-Host "[DryRun] Would push '$branch' to origin." -ForegroundColor Yellow
            return
        }
        git add -A
        git commit -m $Message
        if ($LASTEXITCODE -ne 0) { throw "git commit failed." }
    } else {
        Write-Host "No uncommitted local changes." -ForegroundColor DarkGray
    }

    if ($DryRun) {
        Write-Host "[DryRun] Would push '$branch' to origin." -ForegroundColor Yellow
        return
    }

    Write-Host "`nPushing '$branch' to GitHub..." -ForegroundColor Cyan
    git push origin $branch
    if ($LASTEXITCODE -ne 0) { throw "git push failed." }

    # If GitHub CLI is installed & authenticated, ensure Pages is enabled on this branch
    if ($owner -and $repo -and (Get-Command gh -ErrorAction SilentlyContinue)) {
        gh api "repos/$owner/$repo/pages" 2>$null | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "Enabling GitHub Pages on branch '$branch' (root)..." -ForegroundColor Cyan
            gh api -X POST "repos/$owner/$repo/pages" -f "source[branch]=$branch" -f "source[path]=/" 2>$null | Out-Null
        }
    }

    Write-Host "`nPublished to GitHub!" -ForegroundColor Green
    if ($pagesUrl) {
        Write-Host "Live site:      $pagesUrl" -ForegroundColor Green
        Write-Host "Pages settings: $settingsUrl" -ForegroundColor DarkGray
        Write-Host "(GitHub Pages usually updates within 1-2 minutes after pushing.)" -ForegroundColor DarkGray
    }
}
finally {
    Pop-Location
}
