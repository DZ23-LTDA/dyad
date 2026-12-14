#!/bin/sh
set -eu

repo=$(git rev-parse --show-toplevel)
hook="$repo/.githooks/pre-push"
head=$(git rev-parse HEAD)
base=$(git rev-parse HEAD^)
zero=0000000000000000000000000000000000000000
line="refs/heads/dz23/test $head refs/heads/dz23/test $zero"

expect() {
  name=$1
  expected=$2
  remote_name=$3
  remote_url=$4
  payload=$5
  set +e
  printf '%s\n' "$payload" | sh "$hook" "$remote_name" "$remote_url" >/dev/null 2>&1
  actual=$?
  set -e
  if [ "$actual" -ne "$expected" ]; then
    echo "FAIL $name: expected $expected, got $actual" >&2
    exit 1
  fi
  echo "PASS $name: exit $actual"
}

expect fork_https 0 origin https://github.com/dz23-ltda/dyad.git "$line"
expect fork_ssh 0 origin git@github.com:dz23-ltda/dyad.git "$line"
expect fork_ssh_url 0 origin ssh://git@github.com:22/dz23-ltda/dyad.git "$line"
expect upstream 1 origin https://github.com/dyad-sh/dyad.git "$line"
expect malicious_at_path 1 origin https://evil.com/@github.com/dz23-ltda/dyad.git "$line"
expect malicious_userinfo 1 origin https://github.com@evil.com/dz23-ltda/dyad.git "$line"
expect malicious_at_path_on_github 1 origin https://github.com/@evil/dz23-ltda/dyad.git "$line"
expect wrong_scheme 1 origin http://github.com/DZ23-LTDA/dyad.git "$line"
expect fork_https_port 0 origin https://github.com:443/dz23-ltda/dyad.git "$line"
expect outside_namespace 1 origin https://github.com/dz23-ltda/dyad.git "refs/heads/master $head refs/heads/master $zero"
expect direct_main 1 origin https://github.com/dz23-ltda/dyad.git "refs/heads/dz23/main $head refs/heads/dz23/main $zero"
expect tag 1 origin https://github.com/dz23-ltda/dyad.git "refs/heads/dz23/test $head refs/tags/v0.0.0 $zero"
expect non_fast_forward 1 origin https://github.com/dz23-ltda/dyad.git "refs/heads/dz23/test $base refs/heads/dz23/test $head"
expect fast_forward 0 origin https://github.com/dz23-ltda/dyad.git "refs/heads/dz23/test $head refs/heads/dz23/test $base"
expect wrong_remote_name 1 upstream https://github.com/dz23-ltda/dyad.git "$line"
expect delete 1 origin https://github.com/dz23-ltda/dyad.git "refs/heads/dz23/test $zero refs/heads/dz23/test $head"

echo 'hook tests passed'
