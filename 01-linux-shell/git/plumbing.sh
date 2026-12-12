#!/bin/bash
set -euo pipefail

target="${1:-/tmp/plumbing-demo}"
rm -rf "$target" # Clean earlier run
git init --quiet --initial-branch=main "$target"
cd "$target"

export GIT_AUTHOR_NAME="Lab User" GIT_AUTHOR_EMAIL="author@email.com"
export GIT_COMMITTER_NAME="lab User" GIT_COMMITTER_EMAIL="author@email.com"
export GIT_AUTHOR_DATE="2026-12-09T10:00:00+05:30" GIT_COMMITTER_DATE="2026-12-09T10:00:00+05:30"

echo "==1. Blob: content only, no filename"
blob=$(echo "hello git" | git hash-object -w --stdin)
echo "blob $blob type=$(git cat-file -t "$blob")"

echo "==2. index: stage the blob under a name and mode=="
git update-index --add --cacheinfo 100644 "$blob" hello.txt
git ls-files --stage

echo "==3. tree: snapshot the index=="
tree=$(git write-tree)
echo "tree $tree"
git cat-file -p "$tree"

echo "==4. commit: tree + metadata, no parent root commit=="
c1=$(echo "first commit via plumbing" | git commit-tree "$tree")
echo "commit $c1"
git cat-file -p "$c1"

echo "==5. ref: point branch to commit=="
git update-ref refs/heads/main "$c1"
cat .git/HEAD	# HEAD did not change it was already pointing at the branch

echo "====== FIRST COMMIT COMPLETE ====="

echo "==6. Second commit with a parent=="
blob2=$(echo "second file" | git hash-object -w --stdin)
git update-index --add --cacheinfo 100644 "$blob2" second.txt
tree2=$(git write-tree)
c2=$(echo "second commit via plumbing" | git commit-tree "$tree2" -p "$c1")
git update-ref refs/heads/main "$c2" "$c1"	# assuming the main has not moved


echo "==7. porcelain sees it all"
git log --oneline
git checkout --quiet -- .	# this is the first time both the file are on the disk.
ls 
