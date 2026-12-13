#!/bin/bash
set -euo pipefail
k(){ kubectl -n default "$@"; }
name=audit-test-$$
svc=$(k get svc db -o jsonpath='{.spec.clusterIP}')
ip=$(k get pod -l app=db -o jsonpath='{.items[0].status.podIP}')
web=$(k get svc web -o jsonpath='{.spec.clusterIP}')
img=$(k get deploy web -o jsonpath='{.spec.template.spec.containers[0].image}')
echo "Prediction: web connects to both DB addresses. The temporary pod can reach web but cannot connect to either DB address."
k get networkpolicy db-clients -o json | jq '.spec'
k run "$name" --image="$img" --image-pull-policy=IfNotPresent --restart=Never --labels=app=network-test --dry-run=client -o json --command -- sleep 150 |
 jq '.spec.automountServiceAccountToken=false | .spec.containers[0].resources={requests:{memory:"32Mi"},limits:{memory:"64Mi"}}' | k create -f -
trap 'k delete pod "$name" --wait=false --ignore-not-found' EXIT
k wait --for=condition=Ready pod/"$name" --timeout=60s
sleep 3
probe(){
 k exec "$1" -- python -c '
import socket,sys
try:
    socket.create_connection((sys.argv[1],int(sys.argv[2])),4).close()
    print("CONNECTED")
except TimeoutError: print("TIMEOUT")
except ConnectionRefusedError: print("REFUSED")
' "$2" "$3"
}
control=$(probe "$name" "$web" 8080)
echo "Temporary pod to web: $control"
for dst in "$svc" "$ip"; do
 a=$(probe deploy/web "$dst" 5432)
 b=$(probe "$name" "$dst" 5432)
 echo "$dst:5432 web=$a temporary=$b"
 if [[ $b == CONNECTED ]]; then echo 'FAIL unauthorized connection'
 elif [[ $a == CONNECTED && $control == CONNECTED && $b == TIMEOUT ]]; then echo 'Matches prediction'
 else echo 'Review required. A refusal alone cannot identify the cause.'; fi
done
