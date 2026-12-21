#!/usr/bin/env bash
set -u
echo "== CPU =="; nproc; lscpu | grep -E 'Model name|^CPU\(s\)'
echo "== Memory =="; free -h
echo "== Disk =="; df -h /
echo "== Docker =="; docker --version || echo "docker not available"
docker info 2>&1 | head -5
echo "== Git =="; git --version
