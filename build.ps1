# Builds the static site from src/ into the repo root (served by GitHub Pages).
# Run with PowerShell 7:  pwsh ./build.ps1
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$src = Join-Path $root 'src'
$ver = (Get-Date -Format "yyyyMMddHHmm")

$icons = @{
  system = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="4" width="18" height="12" rx="2"/><path d="M8 20h8M12 16v4"/></svg>'
  light  = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" aria-hidden="true"><circle cx="12" cy="12" r="4"/><path d="M12 2.5v2M12 19.5v2M2.5 12h2M19.5 12h2M5.3 5.3l1.4 1.4M17.3 17.3l1.4 1.4M5.3 18.7l1.4-1.4M17.3 6.7l1.4-1.4"/></svg>'
  dark   = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20 14.5A8 8 0 0 1 9.5 4a8 8 0 1 0 10.5 10.5z"/></svg>'
  win    = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round" aria-hidden="true"><path d="M5 8h14l-1 12H6z"/><path d="M9 8V6a3 3 0 0 1 6 0v2"/></svg>'
  mac    = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="4" y="5" width="16" height="11" rx="1.5"/><path d="M2 19h20"/></svg>'
  phone  = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="7" y="2.5" width="10" height="19" rx="2.5"/><path d="M11 18.5h2"/></svg>'
}

function Store([string]$key, [string]$where, [string]$label, [string]$icon) {
  "<a class=""store is-unlit"" data-store=""$key"" aria-disabled=""true"">$($icons[$icon])<span><small>$where</small><b>$label</b></span></a>"
}

function Layout([string]$title, [string]$desc, [string]$path, [string]$body, [string]$current) {
  $nav = @(
    @{ href = '/stash/'; name = 'Stash' },
    @{ href = '/snapper/'; name = 'Snapper' },
    @{ href = '/voyagent/'; name = 'Voyagent' },
    @{ href = '/roughcut/'; name = 'RoughCut' },
    @{ href = '/support/'; name = 'Support' }
  ) | ForEach-Object {
    $cur = if ($_.name -eq $current) { ' aria-current="page"' } else { '' }
    "<a class=""cap cap--sm"" href=""$($_.href)""$cur>$($_.name)</a>"
  }
  $canonical = "https://squarepegit.com$path"
@"
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$title</title>
<meta name="description" content="$desc">
<link rel="canonical" href="$canonical">
<meta property="og:title" content="$title">
<meta property="og:description" content="$desc">
<meta property="og:url" content="$canonical">
<meta name="theme-color" content="#e3e6ea" media="(prefers-color-scheme: light)">
<meta name="theme-color" content="#0c0c0d" media="(prefers-color-scheme: dark)">
<link rel="icon" href="/assets/img/favicon.png" type="image/png">
<link rel="preload" href="/assets/fonts/archivo-latin.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="/assets/site.css?v=$ver">
<script>try{var t=localStorage.getItem("theme");if(t==="light"||t==="dark")document.documentElement.dataset.theme=t}catch(e){}</script>
</head>
<body>
<a class="skip" href="#main">Skip to content</a>
<header class="top">
  <div class="wrap">
    <a class="brand" href="/" aria-label="SquarePegIT home"><img src="/assets/img/squarepegit-logo.png" width="1000" height="405" alt="SquarePegIT"></a>
    <nav class="nav" aria-label="Main">
      $($nav -join "`n      ")
      <div class="theme" role="group" aria-label="Appearance">
        <button type="button" data-theme-set="system" aria-pressed="true" title="Match system">$($icons.system)<span class="sr-only">Match system</span></button>
        <button type="button" data-theme-set="light" aria-pressed="false" title="Light">$($icons.light)<span class="sr-only">Light</span></button>
        <button type="button" data-theme-set="dark" aria-pressed="false" title="Dark">$($icons.dark)<span class="sr-only">Dark</span></button>
      </div>
    </nav>
  </div>
</header>
<main id="main">
$body
</main>
<footer class="foot">
  <div class="wrap">
    <p>&copy; 2026 SquarePegIT</p>
    <nav aria-label="Footer">
      <a href="/stash/">Stash</a>
      <a href="/snapper/">Snapper</a>
      <a href="/voyagent/">Voyagent</a>
      <a href="/roughcut/">RoughCut</a>
      <a href="/roughcut/help/">RoughCut help</a>
      <a href="/support/">Support</a>
      <a href="/privacy/stash/">Stash privacy</a>
      <a href="/privacy/snapper/">Snapper privacy</a>
      <a href="/privacy/wordnook/">Wordnook privacy</a>
      <a href="/privacy/voyagent/">Voyagent privacy</a>
      <a href="/privacy/roughcut/">RoughCut privacy</a>
    </nav>
  </div>
</footer>
<script src="/assets/site.js?v=$ver"></script>
</body>
</html>
"@
}

function Write-Page([string]$rel, [string]$html) {
  $out = Join-Path $root $rel
  New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null
  [IO.File]::WriteAllText($out, $html, [Text.UTF8Encoding]::new($false))
  Write-Host "wrote $rel"
}

function Expand([string]$file) {
  $t = Get-Content -Raw (Join-Path $src $file)
  # {{store key|where|label|icon}}
  [regex]::Replace($t, '\{\{store ([^|]+)\|([^|]+)\|([^|]+)\|([^}]+)\}\}', { param($m) Store $m.Groups[1].Value $m.Groups[2].Value $m.Groups[3].Value $m.Groups[4].Value })
}

function Policy([string[]]$files) {
  ($files | ForEach-Object {
    $md = Get-Content -Raw (Join-Path $src "policies/$_")
    (ConvertFrom-Markdown -InputObject $md).Html
  }) -join "`n<hr>`n"
}

$pages = @(
  @{ out = 'index.html'; path = '/'; title = 'SquarePegIT: small tools you reach with one key'; desc = 'SquarePegIT makes Stash, a clipboard manager, and Snapper, a screenshot and screen recording tool, for Windows and Mac, Voyagent, a trip organizer for iPhone and iPad, and RoughCut, a gameplay video maker for Windows.'; file = 'home.html'; cur = '' },
  @{ out = 'stash/index.html'; path = '/stash/'; title = 'Stash: clipboard history for Windows, Mac and iPhone'; desc = 'Stash keeps everything you copy. Press Ctrl+Shift+V to search, pin and paste it again. Syncs between Windows, Mac and iPhone through your iCloud.'; file = 'stash.html'; cur = 'Stash' },
  @{ out = 'snapper/index.html'; path = '/snapper/'; title = 'Snapper: screenshots, markup and screen recording'; desc = 'Snapper captures an area, window or whole screen from one key, then lets you mark it up, pin it or record video. For Windows and Mac.'; file = 'snapper.html'; cur = 'Snapper' },
  @{ out = 'voyagent/index.html'; path = '/voyagent/'; title = 'Voyagent: your trips on iPhone and iPad'; desc = 'Forward a booking confirmation to Voyagent and it lands in the right trip, with live flight status, a map, documents and spending. For iPhone and iPad.'; file = 'voyagent.html'; cur = 'Voyagent' },
  @{ out = 'roughcut/index.html'; path = '/roughcut/'; title = 'RoughCut: gameplay videos from your sessions'; desc = 'RoughCut records your game and mic, finds the moments worth watching and makes a first cut for YouTube and Shorts. Its AI runs on your PC. For Windows.'; file = 'roughcut.html'; cur = 'RoughCut' },
  @{ out = 'roughcut/help/index.html'; path = '/roughcut/help/'; title = 'RoughCut help'; desc = 'How to record, review, edit and finish gameplay videos with RoughCut, and how to fix common problems.'; file = 'roughcut-help/index.html'; cur = 'RoughCut' },
  @{ out = 'support/index.html'; path = '/support/'; title = 'Support | SquarePegIT'; desc = 'Get help with Stash, Snapper, Wordnook, Voyagent and RoughCut, or email support@squarepegit.com.'; file = 'support.html'; cur = 'Support' },
  @{ out = '404.html'; path = '/404.html'; title = 'Page not found | SquarePegIT'; desc = 'That page is not here.'; file = '404.html'; cur = '' }
)
# RoughCut's help topics. src/roughcut-help is made in the RoughCut project by installer/help.py: change the text there, not here.
$topics = Get-Content -Raw (Join-Path $src 'roughcut-help/topics.json') | ConvertFrom-Json
foreach ($t in $topics) {
  $pages += @{ out = "roughcut/help/$($t.id)/index.html"; path = "/roughcut/help/$($t.id)/"; title = "$($t.title) | RoughCut help"; desc = $t.summary; file = "roughcut-help/$($t.id).html"; cur = 'RoughCut' }
}
foreach ($p in $pages) { Write-Page $p.out (Layout $p.title $p.desc $p.path (Expand $p.file) $p.cur) }

$policyNav = '<nav class="policy-tabs" aria-label="Privacy policies"><a class="cap cap--sm" href="/privacy/stash/"{0}>Stash</a><a class="cap cap--sm" href="/privacy/snapper/"{1}>Snapper</a><a class="cap cap--sm" href="/privacy/wordnook/"{2}>Wordnook</a><a class="cap cap--sm" href="/privacy/voyagent/"{3}>Voyagent</a><a class="cap cap--sm" href="/privacy/roughcut/"{4}>RoughCut</a></nav>'
$stashBody = "<div class=""wrap""><article class=""prose""><h1>Stash privacy policy</h1><p>Stash keeps your clipboard history on your devices and in your own iCloud or OneDrive. SquarePegIT never receives it. The details for each platform are below.</p>$($policyNav -f ' aria-current="page"', '', '', '', '')$(Policy @('stash-windows.md', 'stash-mac-ios.md'))</article></div>"
Write-Page 'privacy/stash/index.html' (Layout 'Stash privacy policy | SquarePegIT' 'How Stash handles your clipboard history on Windows, Mac and iPhone.' '/privacy/stash/' $stashBody '')
$snapBody = "<div class=""wrap""><article class=""prose""><h1>Snapper privacy policy</h1><p>Snapper keeps your screenshots and recordings on your computer. SquarePegIT never receives them. The details for each platform are below.</p>$($policyNav -f '', ' aria-current="page"', '', '', '')$(Policy @('snapper-windows.md', 'snapper-mac.md'))</article></div>"
Write-Page 'privacy/snapper/index.html' (Layout 'Snapper privacy policy | SquarePegIT' 'How Snapper handles your screenshots and recordings on Windows and Mac.' '/privacy/snapper/' $snapBody '')
$wordBody = "<div class=""wrap""><article class=""prose""><h1>Wordnook privacy policy</h1><p>Wordnook keeps your game progress on your device. Its ads come from Google AdMob, which collects some device data to show them, and a one-time purchase turns them off. The details are below.</p>$($policyNav -f '', '', ' aria-current="page"', '', '')$(Policy @('wordnook-ios.md'))</article></div>"
Write-Page 'privacy/wordnook/index.html' (Layout 'Wordnook privacy policy | SquarePegIT' 'How Wordnook, the cozy word game for iPhone, handles your information and its ads.' '/privacy/wordnook/' $wordBody '')
$voyBody = "<div class=""wrap""><article class=""prose""><h1>Voyagent privacy policy</h1><p>Voyagent keeps your trips, documents and expenses on your devices and in your own iCloud. Our server only handles what you send it for a feature you use, and keeps as little as it can. The details are below.</p>$($policyNav -f '', '', '', ' aria-current="page"', '')$(Policy @('voyagent-ios.md'))</article></div>"
Write-Page 'privacy/voyagent/index.html' (Layout 'Voyagent privacy policy | SquarePegIT' 'How Voyagent, the travel organizer for iPhone, handles your trips and information.' '/privacy/voyagent/' $voyBody '')
$cutBody = "<div class=""wrap""><article class=""prose""><h1>RoughCut privacy policy</h1><p>RoughCut keeps your recordings and videos on your PC. Text about a session goes to Claude or ChatGPT only if you connect one and press Send. The details are below.</p>$($policyNav -f '', '', '', '', ' aria-current="page"')$(Policy @('roughcut-windows.md'))</article></div>"
Write-Page 'privacy/roughcut/index.html' (Layout 'RoughCut privacy policy | SquarePegIT' 'How RoughCut, the gameplay video maker for Windows, handles your recordings and information.' '/privacy/roughcut/' $cutBody '')
