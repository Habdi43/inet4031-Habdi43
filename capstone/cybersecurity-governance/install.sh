#!/bin/bash
set -euo pipefail
sudo apt-get update
sudo apt-get install -y jq curl python3-venv lynis git gh
cd "$(dirname "$0")"
v=~/cybersecurity-governance-venv
python3 -m venv "$v"
if [[ -s requirements.txt ]]; then "$v/bin/pip" install -r requirements.txt; else "$v/bin/pip" install checkov; fi
"$v/bin/pip" freeze > requirements.txt
base=$PWD
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
case $(uname -m) in
 aarch64|arm64) arch=arm64; t=ARM64; g=arm64;;
 x86_64) arch=amd64; t=64bit; g=x64;;
 *) exit 1;;
esac
for repo in aquasecurity/trivy gitleaks/gitleaks zegl/kube-score; do
 bin=${repo##*/}
 curl -fsSL "https://api.github.com/repos/$repo/releases/latest" >release
 ver=$(jq -er '.tag_name|ltrimstr("v")' release)
 case $bin in
 trivy) f=trivy_${ver}_Linux-${t}.tar.gz;;
 gitleaks) f=gitleaks_${ver}_linux_${g}.tar.gz;;
 kube-score) f=kube-score_${ver}_linux_${arch}.tar.gz;;
 esac
 urls=$(jq -r '.assets[].browser_download_url' release)
 curl -fsSL "$(grep '/.*checksums.txt$' <<<"$urls" | head -1)" >sums
 curl -fsSL "$(grep -F "/$f" <<<"$urls" | grep -Fvx '' | head -1)" -o "$f"
 awk -v f="$f" '$2==f {print}' sums | sha256sum -c -
 tar -xzf "$f" "$bin"
 sudo install -m755 "$bin" /usr/local/bin/
done
{
trivy --version
gitleaks version
kube-score version
"$v/bin/checkov" --version
lynis show version
jq --version
git --version
kubectl auth can-i --help | head -n 3
} | tee "$base/TOOL-VERSIONS.txt"
