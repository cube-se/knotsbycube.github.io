#!/usr/bin/env bash
set -Eeuo pipefail

repo_root="$(git rev-parse --show-toplevel)"
cd "$repo_root"

draft_dir="$repo_root/_drafts"
post_dir="$repo_root/_posts"
publish_date="$(date +%Y-%m-%d)"

shopt -s nullglob
drafts=("$draft_dir"/*)
if ((${#drafts[@]} == 0)); then
  printf 'No drafts found in %s.\n' "$draft_dir"
  exit 0
fi

for draft in "${drafts[@]}"; do
  [[ -f "$draft" ]] || continue
  filename="${draft##*/}"
  printf 'Publish "%s"? [y/N] ' "$filename"
  IFS= read -r answer || answer=''
  case "$answer" in
    y|Y|yes|YES|Yes)
      destination="$post_dir/$publish_date-$filename"
      if [[ -e "$destination" ]]; then
        printf 'Skipped: destination already exists: %s\n' "$destination" >&2
        continue
      fi
      mv -- "$draft" "$destination"
      printf 'Moved to %s\n' "$destination"
      ;;
    *)
      printf 'Kept in drafts: %s\n' "$filename"
      ;;
  esac
done
