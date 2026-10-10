#!/bin/sh
set -eu

helper=${1:-"$(dirname "$0")/../docker/git-credential-env"}
expected=$(printf 'username=test-user\npassword=test-token\n')

actual=$(printf 'protocol=https\nhost=github.com\n\n' | \
  GIT_HOST=github.com GIT_USERNAME=test-user GIT_PASSWORD=test-token "$helper" get)
[ "$actual" = "$expected" ]
printf '%s\n' 'PASS: configured HTTPS host receives credentials'

actual=$(printf 'protocol=https\nhost=gitlab.com\n\n' | \
  GIT_HOST=github.com GIT_USERNAME=test-user GIT_PASSWORD=test-token "$helper" get)
[ -z "$actual" ]
printf '%s\n' 'PASS: other HTTPS hosts receive no credentials'

actual=$(printf 'protocol=ssh\nhost=github.com\n\n' | \
  GIT_HOST=github.com GIT_USERNAME=test-user GIT_PASSWORD=test-token "$helper" get)
[ -z "$actual" ]
printf '%s\n' 'PASS: SSH remotes receive no HTTPS credentials'

actual=$(printf 'protocol=https\nhost=github.com\n\n' | \
  GIT_HOST=github.com GIT_USERNAME=test-user GIT_PASSWORD=test-token "$helper" store)
[ -z "$actual" ]
printf '%s\n' 'PASS: store operation does not persist credentials'
