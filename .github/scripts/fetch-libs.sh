#!/usr/bin/env bash
# Copies the compile-only plugin jars from the private MincraServer/registry
# repo into libs/. Needs REGISTRY_SSH_KEY: the private half of a read-only
# deploy key on MincraServer/registry.
set -euo pipefail

# Pinned so builds are reproducible. Bump together with the list below.
REGISTRY_REF=12bc08e0e40ed609fa96537228918bb895c9ed76
JARS=(DungeonMMO.jar OBTeam.jar GSit-2.4.2.jar Jobs5.2.6.1.jar oraxen-1.193.0.jar)

: "${REGISTRY_SSH_KEY:?REGISTRY_SSH_KEY is not set}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
install -m 600 /dev/null "$work/key"
printf '%s\n' "$REGISTRY_SSH_KEY" >"$work/key"
export GIT_SSH_COMMAND="ssh -i $work/key -o IdentitiesOnly=yes -o StrictHostKeyChecking=yes"
mkdir -p ~/.ssh
# github.com host key (https://api.github.com/meta)
echo 'github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl' >>~/.ssh/known_hosts

git init -q "$work/registry"
cd "$work/registry"
git remote add origin git@github.com:MincraServer/registry.git
git config core.sparseCheckout true
printf '/%s\n' "${JARS[@]}" >.git/info/sparse-checkout
git fetch -q --depth 1 --filter=blob:none origin "$REGISTRY_REF"
git checkout -q FETCH_HEAD
cd - >/dev/null
mkdir -p libs
for jar in "${JARS[@]}"; do
	cp "$work/registry/$jar" libs/
done
ls -l libs
