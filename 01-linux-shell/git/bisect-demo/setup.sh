#!/bin/bash
# the script builds a 20-commit repo where commit 13 plnts a bug
set -euo pipefail
target="${1:-/tmp/bisect-demo}"
rm -rf "target"
git init --quiet --initial-branch=main "$target"
cd "$target"
git config user.name "Lab User"
git config user.email "lab@email.com"

# commit 1 : Correct program
cat > add.sh <<'SCRIPT'
#!/bin/bash
echo $(( $1 + $2))
SCRIPT
chmod +x add.sh
git add add.sh
git commit --quiet -m "commit 1: add.sh works"

# run a loop of commiting 
for i in $(seq 2 20); do
	echo "change $i" >> notes.txt
	if [ "$i" -eq 13 ]; then
		sed -i.bak 's/+ \$2/+ $2 +1/' add.sh && rm -f add.sh.bak
	fi
	git add -A
	git commit --quiet -m "commit $i: routine change"
done
git log --oneline | head -3
