#!/usr/bin/bash
set -e

bundle install

jekyll build --config flags/blog.yaml,flags/git-hub.yaml
git add docs/
git commit --message "Publish site." docs/
git push

jekyll build --config flags/blog.yaml,flags/neocities.yaml
neocities push docs/
git restore docs/

git status
