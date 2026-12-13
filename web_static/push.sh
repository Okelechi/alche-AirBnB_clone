#!/usr/bin/env bash
# Stage all changes, commit with the given message, and push
msg="$*"
if [ -z "$msg" ]; then
    read -r -p "Commit message: " msg
fi
if [ -z "$msg" ]; then
    echo "Commit message cannot be empty"
    exit 1
fi
git add . && git commit -m "$msg" && git push
