# Git Internals Labs

`plumbing.sh` Builds two commits with plumbing only. Hashes are reproducible.
`bisect.demo/setup.sh` + `test.sh` 20 commmit repo with bug planeted for testing git bisect. Bug in commit 13.
`history_drill.sh` Repo with main, a release and a messy feture branch. For testing merge, cherry pick, rebase and reflog recovery.

All scripts build throwaway repos in `/tmp` and never touch this repo.
