#!/usr/bin/env bash
# Render our GitHub masthead using Compasless artwork from the company site.
# Run from the repository root with librsvg, Manrope and Noto Sans Mono installed.
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
base=https://compasless.github.io
if [ "$#" = 1 ]; then
  cp "$1/assets/compasless-mark.png" "$work/mark.png"
  cp "$1/assets/arati/hero.webp" "$work/hero.webp"
else
  curl -fsSL "$base/assets/compasless-mark.png" -o "$work/mark.png"
  curl -fsSL "$base/assets/arati/hero.webp" -o "$work/hero.webp"
fi
mkdir -p profile/assets
cat > "$work/layout.svg" <<SVG
<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="1760" height="596" viewBox="0 0 1760 596">
  <rect width="1760" height="596" fill="#08090a"/>
  <image xlink:href="data:image/webp;base64,$(base64 -w0 "$work/hero.webp")" x="840" y="-55" width="868" height="620"/>
  <image xlink:href="data:image/png;base64,$(base64 -w0 "$work/mark.png")" x="59" y="42" width="111" height="111"/>
  <g fill="#f8f7f4" font-family="Manrope, sans-serif">
    <text x="68" y="283" font-size="127" font-weight="800" letter-spacing="-7">Compasless</text>
    <text x="77" y="368" font-size="40" font-weight="500" letter-spacing="-1">Find the problem. Solve it, anyhow.</text>
  </g>
  <g fill="#c5c5cc" font-family="Noto Sans Mono, monospace" letter-spacing="2.6" font-size="23">
    <text x="80" y="544">OPEN-SOURCE ROBOTICS</text>
    <text x="1682" y="544" text-anchor="end">DHAKA, BD</text>
  </g>
  <path d="M475 535 H1454" stroke="#464646" stroke-width="2"/>
  <path d="M475 535 H553" stroke="#ff4935" stroke-width="4"/>
</svg>
SVG
rsvg-convert "$work/layout.svg" -o profile/assets/compasless.png
