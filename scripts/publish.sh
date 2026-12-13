#!/usr/bin/env bash
set -Eeuo pipefail

REMOTE="${REMOTE:-origin}"
SOURCE_BRANCH="${SOURCE_BRANCH:-main}"
SITE_BRANCH="${SITE_BRANCH:-gh-pages}"
DEPLOY_ENV="${JEKYLL_ENV:-production}"

repo_root="$(git rev-parse --show-toplevel)"
cd "$repo_root"

die() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

current_branch="$(git branch --show-current)"
[[ "$current_branch" == "$SOURCE_BRANCH" ]] || die "Run this script from the '$SOURCE_BRANCH' branch (currently on '$current_branch')."
[[ -z "$(git status --porcelain)" ]] || die "Working tree must be clean before publishing."
git remote get-url "$REMOTE" >/dev/null 2>&1 || die "Git remote '$REMOTE' was not found."

git fetch --prune "$REMOTE"
git show-ref --verify --quiet "refs/remotes/$REMOTE/$SITE_BRANCH" || die "Remote branch '$REMOTE/$SITE_BRANCH' does not exist. Create it before publishing."

source_sha="$(git rev-parse --short "$SOURCE_BRANCH")"
tmp_dir="$(mktemp -d "${TMPDIR:-/tmp}/ropesbycube-publish.XXXXXX")"
worktree_dir="$tmp_dir/worktree"
worktree_added=false

cleanup() {
  if [[ "$worktree_added" == true ]]; then
    git worktree remove --force "$worktree_dir" >/dev/null 2>&1 || true
  fi
  rm -rf -- "$tmp_dir"
}
trap cleanup EXIT

site_dir="$tmp_dir/site"
JEKYLL_ENV="$DEPLOY_ENV" jekyll build --destination "$site_dir"
printf 'Jekyll build succeeded with JEKYLL_ENV=%s.\n' "$DEPLOY_ENV"

git worktree add --detach "$worktree_dir" "$REMOTE/$SITE_BRANCH"
worktree_added=true

# Replace the generated site's tracked, untracked, and ignored files in the
# isolated worktree while leaving its .git metadata in place.
git -C "$worktree_dir" rm -r --quiet --ignore-unmatch .
git -C "$worktree_dir" clean -fdx --quiet
cp -a "$site_dir/." "$worktree_dir/"

git -C "$worktree_dir" add --all
if git -C "$worktree_dir" diff --cached --quiet; then
  printf 'The generated site is unchanged; nothing to publish.\n'
  exit 0
fi

git -C "$worktree_dir" commit -m "Publish $SOURCE_BRANCH ($source_sha)"
git -C "$worktree_dir" push "$REMOTE" "HEAD:refs/heads/$SITE_BRANCH"
printf 'Published %s to %s/%s.\n' "$source_sha" "$REMOTE" "$SITE_BRANCH"
