#!/bin/sh
# Run once per clone:  sh scripts/install-hooks.sh
# Installs a pre-commit hook that runs scripts/check-student-data.sh on every commit.
top=$(git rev-parse --show-toplevel) || exit 1
hook="$top/.git/hooks/pre-commit"
if [ -e "$hook" ] && ! grep -q check-student-data "$hook"; then
  echo "A different pre-commit hook already exists at $hook; not overwriting it." >&2
  echo "Add this line to it:  sh \"\$(git rev-parse --show-toplevel)/scripts/check-student-data.sh\" --staged || exit 1" >&2
  exit 1
fi
printf '%s\n' '#!/bin/sh' 'exec sh "$(git rev-parse --show-toplevel)/scripts/check-student-data.sh" --staged' > "$hook"
chmod +x "$hook"
echo "Installed the student-data check as $hook"
