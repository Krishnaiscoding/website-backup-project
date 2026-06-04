#!/bin/bash

TIMESTAMP=$(date +%Y%m%d-%H%M%S)

mkdir -p backup

cp -r website backup/website-$TIMESTAMP

echo "Backup created at $TIMESTAMP"
