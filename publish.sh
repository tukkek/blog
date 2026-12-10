#!/usr/bin/bash
set -e

push(){
  git add docs/
  git commit --message "Publish site." docs/
  git push
}

bundle install

jekyll build --config flags/blog.yaml,flags/git-hub.yaml
push

jekyll build --config flags/blog.yaml,flags/neocities.yaml
neocities push docs/
push

git status
