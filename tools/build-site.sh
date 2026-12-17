#!/bin/sh
# Wraps web/index.html (a page body, as published on claude.ai) into a standalone page in _site/.
set -e
cd "$(dirname "$0")/.."
mkdir -p _site
{
  cat <<'HEAD'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="description" content="A live map of the solar system, printed like a risograph poster: planets, dwarf planets, comets, the belts, the heliopause, the Oort cloud and the Voyagers, with a written guide.">
<meta name="theme-color" content="#ECE9E1">
<link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32'%3E%3Ccircle cx='16' cy='16' r='15' fill='%23ECE9E1'/%3E%3Cg stroke='%231D2140' stroke-width='2'%3E%3Cpath d='M16 2v6M16 24v6M2 16h6M24 16h6M6 6l4 4M22 22l4 4M26 6l-4 4M10 22l-4 4'/%3E%3Ccircle cx='16' cy='16' r='6.5' fill='%23E8DA6A'/%3E%3C/g%3E%3C/svg%3E">
<style>body{margin:0}[hidden]{display:none!important}</style>
</head>
<body>
HEAD
  cat web/index.html
  printf '\n</body>\n</html>\n'
} > _site/index.html
echo "built _site/index.html"
