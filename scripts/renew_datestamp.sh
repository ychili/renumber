#!/bin/sh

# Update the header datestamp in the manpage with the current date.

set -eu

for __file; do
    # Get the current UTC date string in the form YYYY-MM-DD:
    _today="$(date -u +%Y-%m-%d)"
    # In the first line of $__file, replace the old date with $_today:
    sed -i -E "1s/[0-9]{4}-[0-9]{2}-[0-9]{2}/${_today}/1" "$__file"
done
