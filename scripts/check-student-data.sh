#!/bin/sh
# Refuses commits, and flags pushes, that look like student records.
# The reason is in DATA-POLICY.md. This is a safety net, not the policy: it
# cannot recognise a name in a sentence, and passing it does not make a file safe.
#
#   sh scripts/check-student-data.sh --staged   what you are about to commit (pre-commit hook)
#   sh scripts/check-student-data.sh --tree     every tracked file (GitHub Action)

mode=${1:---staged}

NETID='(^|[^A-Za-z0-9])f00[0-9a-z]{4}([^A-Za-z0-9]|$)'
STUDENT_EMAIL='[A-Za-z0-9._-]+\.[0-9]{2}@dartmouth\.edu'
BAD_EXT='\.(csv|tsv|xls|xlsx|numbers)$'
BAD_NAME='(gradebook|grades[-_. ]|roster|canvas[-_ ]?export|submissions?[-_. /]|accommodation)'
# The policy and this script describe the patterns, so they are not scanned.
SKIP=':(exclude)DATA-POLICY.md :(exclude)scripts/check-student-data.sh'

case "$mode" in
  --staged)
    files=$(git diff --cached --name-only --diff-filter=ACMR)
    # shellcheck disable=SC2086
    content=$(git diff --cached -U0 --diff-filter=ACMR -- . $SKIP \
      | grep '^+' | grep -v '^+++' | grep -E "$NETID|$STUDENT_EMAIL")
    ;;
  --tree)
    files=$(git ls-files)
    # File and line only: never print the matching text into a CI log.
    # shellcheck disable=SC2086
    content=$(git grep -nIE "$NETID|$STUDENT_EMAIL" -- . $SKIP | cut -d: -f1,2)
    ;;
  *)
    echo "usage: sh $0 --staged | --tree" >&2
    exit 2
    ;;
esac

names=$(printf '%s\n' "$files" | grep -Ei "$BAD_EXT|$BAD_NAME")

if [ -z "$names" ] && [ -z "$content" ]; then
  exit 0
fi

echo "" >&2
echo "BLOCKED: this looks like student-identifiable data. See DATA-POLICY.md in the private cogs1 repo." >&2
if [ -n "$names" ]; then
  echo "" >&2
  echo "Files whose type or name is not allowed here:" >&2
  printf '%s\n' "$names" | sed 's/^/  /' >&2
fi
if [ -n "$content" ]; then
  echo "" >&2
  echo "NetIDs or student email addresses found:" >&2
  printf '%s\n' "$content" | sed 's/^/  /' >&2
fi
echo "" >&2
echo "Move it to Canvas or a Dartmouth Drive/Dropbox folder instead." >&2
echo "False positive? Commit with --no-verify and say why in the message." >&2
exit 1
