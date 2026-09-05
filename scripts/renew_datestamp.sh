#!/bin/sh

# Update the header datestamp in the manpage with its last modification date,
# as reported by the file's most recent Git committer date.
# This requires installed Git running in a checked out repo.

set -eu

for __file; do
    # Get the committer date in UNIX timestamp form:
    _CommitterDate="$(git log -1 --pretty=format:%ct "$__file")"
    # Convert it to a UTC date string in the form YYYY-MM-DD:
    _CommitterDate="$(date -u -d "@${_CommitterDate}" +%Y-%m-%d)"
    # In the first line of $__file, replace the old date with $_CommitterDate:
    sed -i -E "1s/[0-9]{4}-[0-9]{2}-[0-9]{2}/${_CommitterDate}/1" "$__file"
done
