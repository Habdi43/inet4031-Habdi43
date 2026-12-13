#!/bin/bash
set -eu
k3d cluster list
kubectl config current-context
k(){ kubectl --context k3d-myapp -n default "$@"; }
k get nodes
k get pods -o wide
k get svc web db
k get endpointslices
k get networkpolicy
k get events --sort-by=.metadata.creationTimestamp | tail -15
for ns in default monitoring; do
  if [[ $ns == monitoring ]]; then
    kubectl --context k3d-myapp -n monitoring get pods
  fi
  for pod in $(kubectl --context k3d-myapp -n "$ns" get pods -o name | grep -E '^pod/(web-|prometheus-server-)'); do
    for flag in '' --previous; do
      kubectl --context k3d-myapp -n "$ns" logs "$pod" --all-containers --tail=25 $flag || true
    done
  done
done
