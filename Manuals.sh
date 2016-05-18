#!/bin/bash
#
# Create Manuals.md
#
(
    echo '### Manuals'
    for f in manuals/*; do
        echo "* [$(basename $f)]($f)"
    done
) > Manuals.md
