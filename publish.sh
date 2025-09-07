#!/usr/bin/env bash
set -euo pipefail

# ====== CONFIG ======
GH_USER="iranlegal"
REPO="iranlegalgo"
DOMAIN="www.iran-legal.com"
REMOTE="https://github.com/${GH_USER}/${REPO}.git"
VERSION="v0.1.0"
# ====================

# init git
git init -b main
git add .
git commit -m "initial: iranlegalgo (docs & links)"

# ensure module path (already set)
gomodpath="github.com/${GH_USER}/${REPO}"

# set remote & push
git remote add origin "${REMOTE}"
git tag "${VERSION}"
git push -u origin main --tags

# trigger indexing via Go proxy (optional)
GOPROXY=proxy.golang.org go list -m "${gomodpath}@${VERSION}" || true

echo
echo "Open pkg.go.dev page:"
echo "  https://pkg.go.dev/${gomodpath}@${VERSION}"
echo
