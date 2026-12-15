#!/bin/bash
# Print popularity and maintenance facts for each argument, one tab-separated line each.
# usage: repo-vitals.sh owner/repo... npm:<package>... pypi:<package>...
#   owner/repo     full name, stars, last push, archived flag, latest release tag and date
#   npm:<package>  downloads in the last month (api.npmjs.org)
#   pypi:<package> downloads in the last month (pypistats.org)
set -uo pipefail
if [ $# -eq 0 ] || [ "$1" = -h ] || [ "$1" = --help ]; then
	sed -n 3,6p "$0" >&2
	exit 2
fi
command -v jq >/dev/null || {
	echo "error: jq is missing. Install it first, see references/setup.md" >&2
	exit 1
}
use_gh=0
for arg in "$@"; do # choose the GitHub client once, and only when a repository is asked for
	case $arg in
	npm:* | pypi:*) ;;
	*)
		if command -v gh >/dev/null && gh auth status >/dev/null 2>&1; then
			use_gh=1
		else
			echo "note: gh is missing or not logged in, so this reads the GitHub API without a token (60 calls an hour)" >&2
		fi
		break
		;;
	esac
done
github() { # print the JSON of one GitHub API path
	if [ "$use_gh" = 1 ]; then gh api "$1"; else curl -fsS "https://api.github.com/$1"; fi
}
for arg in "$@"; do
	case $arg in
	npm:*)
		n=$(curl -fs "https://api.npmjs.org/downloads/point/last-month/${arg#npm:}" | jq -r .downloads) || n=NOT-FOUND
		printf '%s\tdownloads-last-month\t%s\n' "$arg" "$n"
		;;
	pypi:*)
		n=$(curl -fs "https://pypistats.org/api/packages/${arg#pypi:}/recent" | jq -r .data.last_month) || n=NOT-FOUND
		printf '%s\tdownloads-last-month\t%s\n' "$arg" "$n"
		;;
	*)
		info=$(github "repos/$arg" 2>/dev/null | jq -r '[.full_name, .stargazers_count, .pushed_at[0:10], .archived] | @tsv') || info="$arg	NOT-FOUND"
		rel=$(github "repos/$arg/releases/latest" 2>/dev/null | jq -r '[.tag_name, .published_at[0:10]] | @tsv') || rel=no-release
		printf '%s\t%s\n' "$info" "$rel"
		;;
	esac
done
