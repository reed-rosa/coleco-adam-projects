#!/usr/bin/env bash
# Dan Eicher's ADAM pack, December 13, 2025 edition.
# Run from the folder where you want the tschak909 directory.

set -u
if ! command -v git >/dev/null 2>&1; then
    echo "Git is required. On Windows, run this from Git Bash." >&2
    exit 1
fi

repos=(
    eoslib
    smartkeyslib
    eos-tools
    adam-sonic-screwdriver
    colecovision-targ
    the-big-adam-talk
    os7lib
    scott-free-adam
    adam-vram-tester
    vhs-head
    adam-hello-world
    adam-block-read
    fujinet-adam-logo
    adam-tapewipe
    adam-qcopy
    adam-smartkeys-test
    ddp
    find-pascal
    formatting-digital-data-packs
)

mkdir -p tschak909 || exit 1
cd tschak909 || exit 1
echo "Downloading to $PWD"

cloned=0
skipped=0
failed=0
for repo in "${repos[@]}"; do
    if [[ -e "$repo" || -L "$repo" ]]; then
        echo "Skipping $repo (already exists)"
        ((skipped += 1))
    elif git clone "https://github.com/tschak909/$repo.git" "$repo"; then
        ((cloned += 1))
    else
        echo "Could not clone $repo" >&2
        ((failed += 1))
    fi
done

echo "Cloned $cloned, skipped $skipped, failed $failed."
[[ $failed -eq 0 ]]
