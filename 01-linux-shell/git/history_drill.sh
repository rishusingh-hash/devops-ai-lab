#!/bin/bash

# history_drill.sh : build a small repo for merge, rebase, cherry pick and reflog drills
set -euo pipefail
target="${1:-/tmp/history-drill}"
rm -rf "$target"
git init --quiet --initial-branch=main "$target"
cd "$target"
git config user.name "Lab User"
git config user.email "lab@email.com"

commit() { echo "$2" >> "$1"; git add "$1"; git commit --quiet -m "$3"; }
# here we have defined a function which has variables which are needed for the commit 
# $1 file to change $2 line to append $3 commit message

commit app.txt "v1 core"	"feat: core app"
commit app.txt "v1 config"	"feat: config loader"
git branch release/1.0 		# release cuts here
commit app.txt "v2 metric" 	"feat: metric endpoint"

git switch --quiet -c feature/login main~1
commit login.txt "login form"		"feat: login form"
commit login.txt "login typo"		"WIP"
commit login.txt "session handling"	"fix: session handling"

git switch --quiet main
commit config.txt "empty config ok"	"fix: handle empty config"

git log --oneline --graph --all --decorate

