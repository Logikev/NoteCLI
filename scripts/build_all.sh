#!/usr/bin/env bash
set -euo pipefail
mkdir -p dist
GOOS=darwin  GOARCH=arm64 go build -ldflags="-s -w" -o dist/note-darwin-arm64 ./cmd/note
GOOS=darwin  GOARCH=amd64 go build -ldflags="-s -w" -o dist/note-darwin-amd64 ./cmd/note
GOOS=linux   GOARCH=amd64 go build -ldflags="-s -w" -o dist/note-linux-amd64 ./cmd/note
GOOS=linux   GOARCH=arm64 go build -ldflags="-s -w" -o dist/note-linux-arm64 ./cmd/note
GOOS=windows GOARCH=amd64 go build -ldflags="-s -w" -o dist/note-windows-amd64.exe ./cmd/note
