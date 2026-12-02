#!/bin/bash
# Membuat versi mandiri (docs/index.html + ikon) dari resize-foto.html, untuk di-hosting sendiri (misal GitHub Pages).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p docs

# Ikon Layar Utama 180x180 (pakai ikon aplikasi Mac bila ada)
for ICNS in "/Applications/Resize Foto.app/Contents/Resources/AppIcon.icns" \
            "../ResizeFoto/build/Resize Foto.app/Contents/Resources/AppIcon.icns"; do
  if [ -f "$ICNS" ]; then
    sips -s format png -Z 180 "$ICNS" --out docs/apple-touch-icon.png >/dev/null
    break
  fi
done

{
cat <<'HEAD'
<!doctype html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-title" content="Resize Foto">
<meta name="apple-mobile-web-app-status-bar-style" content="default">
<meta name="theme-color" content="#eef1f3" media="(prefers-color-scheme: light)">
<meta name="theme-color" content="#0e1418" media="(prefers-color-scheme: dark)">
<link rel="apple-touch-icon" href="apple-touch-icon.png">
<style>:root{color-scheme:light dark;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0}img{max-width:100%}[hidden]{display:none!important}</style>
</head>
<body>
HEAD
cat resize-foto.html
printf '\n</body>\n</html>\n'
} > docs/index.html
touch docs/.nojekyll
echo "Selesai: docs/index.html"
