#!/bin/bash
git config --global user.name ''
git config --global user.email ''
git remote set-url origin https://$GITHUB_TOKEN@github.com/$GITHUB_REPOSITORY
git add .
git commit -m "Bump build number"
git push origin HEAD
