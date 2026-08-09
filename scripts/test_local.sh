#!/usr/bin/env bash
set -euo pipefail

go test ./...
go build -o note ./cmd/note

TEST_PARENT="$HOME/Documents/notecli-fixed-test"
rm -rf "$TEST_PARENT"
mkdir -p "$TEST_PARENT"
BIN="$PWD/note"

cd "$TEST_PARENT"
"$BIN" init "Release Test" --versioning local
cd release-test
"$BIN" n "Testing app" --handle dev --body "this is an initial test" --no-edit
"$BIN" ls
"$BIN" s @dev
"$BIN" h @dev
"$BIN" doctor
