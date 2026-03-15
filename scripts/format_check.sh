#!/usr/bin/env bash
set -euo pipefail

# Check if clang-format would change any source file. Returns non-zero if formatting needed.
CLANG_FORMAT=$(which clang-format || true)
if [ -z "$CLANG_FORMAT" ]; then
  echo "clang-format not found; install clang-format to run this check." >&2
  exit 2
fi

bad=0
while IFS= read -r -d '' file; do
  out=$($CLANG_FORMAT -style=file -output-replacements-xml "$file")
  if echo "$out" | grep -q "<replacement "; then
    echo "Formatting needed: $file"
    bad=1
  fi
done < <(find . -name "*.cpp" -o -name "*.hpp" -o -name "*.h" -o -name "*.c" -print0)

exit $bad
