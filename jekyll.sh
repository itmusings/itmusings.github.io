#!/bin/bash
# Local preview at http://localhost:4000
# Pass --future to include posts dated in the future, e.g. ./jekyll.sh --future
set -e
for p in /opt/homebrew/opt/ruby/bin /usr/local/opt/ruby/bin; do
  [ -d "$p" ] && export PATH="$p:$PATH"
done
cd "$(dirname "$0")"
bundle install
bundle exec jekyll serve "$@"
