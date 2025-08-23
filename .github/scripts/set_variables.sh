#!/bin/bash

# Assign variables
NOW=$(date +'%Y-%m-%dT%H:%M:%S')
PROJECT_NAME=$(grep '^name:' pubspec.yaml | cut -d ' ' -f2)
VERSION_NUMBER=$(grep '^version:' pubspec.yaml | cut -d ' ' -f2 | cut -d '+' -f1)
BUILD_NUMBER=$(grep '^version:' pubspec.yaml | cut -d ' ' -f2 | cut -d '+' -f2)

# Set GitHub environment
echo "NOW=$NOW" >> $GITHUB_ENV
echo "PROJECT_NAME=$PROJECT_NAME" >> $GITHUB_ENV
echo "VERSION_NUMBER=$VERSION_NUMBER" >> $GITHUB_ENV
echo "BUILD_NUMBER=$BUILD_NUMBER" >> $GITHUB_ENV

# Display them
echo "NOW=$NOW"
echo "PROJECT_NAME=$PROJECT_NAME"
echo "VERSION_NUMBER=$VERSION_NUMBER"
echo "BUILD_NUMBER=$BUILD_NUMBER"