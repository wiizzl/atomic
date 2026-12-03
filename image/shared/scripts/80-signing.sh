#!/bin/bash

test -f /etc/pki/containers/atomic.pub

policy=/etc/containers/policy.json
source=$policy
[[ -f $source ]] || source=/usr/share/containers/policy.json

jq '.transports.docker["ghcr.io/wiizzl/atomic"] = [{
  type: "sigstoreSigned",
  keyPath: "/etc/pki/containers/atomic.pub",
  signedIdentity: { type: "matchRepository" }
}]' "$source" >"$policy.new"
mv "$policy.new" "$policy"
