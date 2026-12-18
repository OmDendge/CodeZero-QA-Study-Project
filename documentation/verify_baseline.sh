#!/usr/bin/env bash
# Source-level baseline for CodeZero answer verification. Usage: ./verify_baseline.sh <express_dir> <router_dir>
# Run in Git Bash on Windows or any POSIX shell. Read-only: no files are modified.
E=${1:-express}; R=${2:-router}
echo "# generated: $(date -u +%Y-%m-%dT%H:%M:%SZ)  git: $(git --version)"
for d in "$E" "$R"; do echo "## $d"; git -C "$d" rev-parse HEAD; git -C "$d" branch --show-current; git -C "$d" log -1 --format='%ad' --date=iso; grep -m1 '"version"' "$d/package.json"; done
echo "## express: router dependency (package.json)"; grep -n '"router"' "$E/package.json"
echo "## express: require('router') in lib"; git -C "$E" grep -n "require('router')" -- lib
echo "## express: tracked files / top-level layout"; git -C "$E" ls-files | wc -l; git -C "$E" ls-files | cut -d/ -f1 | sort | uniq -c | sort -rn | head -6; git -C "$E" ls-files lib
echo "## express: entry point"; tail -n1 "$E/index.js"; grep -c '"main"' "$E/package.json"
echo "## express: createApplication / app.use / proxy to router"; git -C "$E" grep -n "function createApplication\|^exports.Router\|^app.use = \|^app.handle = \|router.use(path, fn)\|this.router.handle" -- lib
echo "## router: public API anchors"; git -C "$R" grep -n "^Router.prototype.use = \|^Router.prototype.handle = \|^Router.prototype.route = \|^module.exports = Router" -- index.js; git -C "$R" ls-files lib index.js
echo "## git: last 3 commits (express)"; git -C "$E" log -n 3 --format='%h|%an|%ad|%s' --date=short
echo "## git: blame samples"; git -C "$E" blame -L 190,190 --date=short lib/application.js; git -C "$E" blame -L 36,36 --date=short lib/express.js
echo "## git: file history count (lib/application.js)"; git -C "$E" log --oneline -- lib/application.js | wc -l
echo "## git: compare v5.1.0..v5.2.0"; git -C "$E" log --oneline v5.1.0..v5.2.0 | wc -l; git -C "$E" diff --stat v5.1.0 v5.2.0 | tail -n1
echo "## git: tags / stashes"; git -C "$E" tag | wc -l; git -C "$E" stash list | wc -l
echo "## negative: frobnicate occurrences (expect 0)"; git -C "$E" grep -n frobnicate | wc -l
