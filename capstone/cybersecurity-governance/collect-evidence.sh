#!/bin/bash
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
base=capstone/cybersecurity-governance
d=$base/evidence/$(date -u +%Y%m%dT%H%M%SZ)-$$
mkdir -p "$d"
echo "$d"
trap 'rc=$?; echo "exit=$rc seconds=$SECONDS" > "$d/run.txt"; (cd "$d" && sha256sum -- * > ../sum-$$ && mv ../sum-$$ SHA256SUMS)' EXIT
[[ $(kubectl config current-context) == "${AUDIT_CONTEXT:-k3d-myapp}" ]]
k(){ kubectl -n default "$@"; }
git rev-parse HEAD > "$d/commit.txt"
if [[ $(kubectl config current-context) == k3d-myapp ]]; then k3d cluster list > "$d/cluster.txt"; else kubectl config current-context > "$d/cluster.txt"; fi
k get nodes > "$d/nodes.txt"
k get pods > "$d/pods.txt"
kubectl -n monitoring get pods > "$d/monitoring.txt"
k get networkpolicy -o json | jq -e '.items|map({name:.metadata.name,spec})' > "$d/network.json"
k get sa default > "$d/account.txt"
k wait --for=condition=Ready nodes --all --timeout=45s
for app in web db; do k rollout status deploy/"$app" --timeout=60s; done
kubectl -n monitoring rollout status deploy/prometheus-server --timeout=60s
# Keep the two port forwards in separate terminals as required by the lab.
curl -fsS --max-time 10 http://127.0.0.1:8080/health > "$d/health.txt"
curl -fsS --max-time 10 'http://127.0.0.1:9090/api/v1/query?query=up' | jq -e 'select(.status=="success" and (.data.result|length)>0)' > "$d/up.json"
if [[ -f week-6/pq.sh ]]; then PROM_URL=http://127.0.0.1:9090 bash week-6/pq.sh up > "$d/query.txt"; fi
gh api 'repos/{owner}/{repo}/rulesets' --jq '.[]|[.name,.enforcement]' > "$d/rules.txt" || echo "Rules unavailable" > "$d/rules.txt"
gh api "repos/{owner}/{repo}/rules/branches/main" > "$d/protection.json" || gh api "repos/{owner}/{repo}/branches/main/protection" > "$d/protection.json" || echo "Manual review required"  > "$d/protection.json"
checkov=~/cybersecurity-governance-venv/bin/checkov
{ trivy --version; gitleaks version; kube-score version; "$checkov" --version; jq --version; lynis show version; } > "$d/tools.txt"
test "$(git rev-parse --is-shallow-repository)" = false
gitleaks git --log-opts=--all --redact --exit-code 10 --report-format json --report-path "$d/history.json" . || [[ $? == 10 ]]
compgen -G 'week-5/*.tf' >/dev/null
trivy config --format json --output "$d/config.json" week-5
"$checkov" -d week-5 --framework terraform --compact --quiet --soft-fail > "$d/tofu.txt"
k get deploy web db -o yaml | kube-score score - --exit-one-on-warning > "$d/workload.txt" || [[ $? == 1 && -s $d/workload.txt ]]
img=$(k get deploy web -o jsonpath='{.spec.template.spec.containers[0].image}')
echo "$img" > "$d/image.txt"
docker image inspect "$img" --format '{{.Id}}' >> "$d/image.txt"
k get pods -l app=web -o jsonpath='{.items[*].status.containerStatuses[*].imageID}' >> "$d/image.txt"
trivy image --image-src docker --scanners vuln --severity HIGH,CRITICAL --format json --output "$d/image.json" "$img"
jq '[.Results[]?.Vulnerabilities[]?]|length' "$d/image.json" > "$d/count.txt"
trivy image --image-src docker --format cyclonedx --output "$d/sbom.json" "$img"
for item in default/web monitoring/prometheus-server; do
 ns=${item%/*}
 sa=$(kubectl -n "$ns" get deploy "${item#*/}" -o jsonpath='{.spec.template.spec.serviceAccountName}')
 id=system:serviceaccount:$ns:${sa:-default}
 for test in 'delete pods' 'create deployments' 'delete secrets' 'create rolebindings'; do
   actual=$(k auth can-i $test --as="$id") || [[ $actual == no ]]
   echo "$id $test expected=no actual=$actual"
 done
done > "$d/rbac.txt"
bash "$base/network.sh" > "$d/traffic.txt" 2>&1
echo "Collection finished. Review findings and image identity before staging."
