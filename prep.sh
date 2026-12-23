#!/bin/sh
# Temporary: adds Evergreen Common Lisp (EGCL) support to trivial-cltl2
# until the upstream pull request below is merged.  Upstream source is
# unchanged: https://github.com/Zulu-Inuoe/trivial-cltl2
#   PR: https://github.com/Zulu-Inuoe/trivial-cltl2/pull/10
set -eu
patch=/github/workspace/egcl.patch
if patch -p1 -R --dry-run -s -f < "$patch" >/dev/null 2>&1; then
    echo "egcl.patch is already in upstream; remove it and prep.sh from this repo."
    exit 0
fi
patch -p1 --forward < "$patch"
