#!/bin/bash
# Prints where checkout left credentials: config names and files only, never values.
echo "== git config names (with includes) and origin"
git config --list --show-origin --includes --name-only | sed "s|$RUNNER_TEMP|\$RUNNER_TEMP|g"
echo "== auth-like keys and value lengths"
git config --includes --get-regexp '(extraheader|credential|sshcommand|insteadof|includeif)' | while read -r k v; do echo "$k len=${#v}"; done
echo "== files under RUNNER_TEMP naming a header"
grep -rl -i 'extraheader\|AUTHORIZATION' "$RUNNER_TEMP" 2>/dev/null | sed "s|$RUNNER_TEMP|\$RUNNER_TEMP|g"
echo "== .git/config mentions authorization: $(grep -ci authorization .git/config)"
echo "== ls-remote with stored credentials (exit status only)"
git ls-remote origin HEAD > /dev/null 2>&1; echo "ls-remote=$?"
echo "== push dry-run (exit status only)"
git push --dry-run origin HEAD:refs/heads/probe-dryrun-never > /dev/null 2>&1; echo "push-dry-run=$?"
