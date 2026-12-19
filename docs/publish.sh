#!/usr/bin/bash
set -e

git status
git diff --quiet
echo

bundle install
echo

jekyll build --config flags/blog.yaml,flags/git-hub.yaml
git add docs/
git commit --message "Publish site." docs/
git push
echo

jekyll build --config flags/blog.yaml,flags/neocities.yaml
neocities push docs/
git restore docs/
echo

git status
echo
