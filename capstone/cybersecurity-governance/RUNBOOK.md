# Harborlight Logistics • Cybersecurity and Governance
Elena needs reproducible evidence for the statustracker customer renewal. This draft assumes Ubuntu, k3d-myapp, default/web and default/db, monitoring/prometheus-server, and week-5 OpenTofu.

## Start from the course repository root
Check git status and git remote -v. Start from the current course base with git switch -c week11-kickoff or switch to the existing branch. Copy the extracted capstone and docs files here. Merge existing files manually if present. Run the following in Bash.

    p=capstone/cybersecurity-governance
    bash "$p/diagnose.sh"

If stopped, start with k3d cluster start myapp. Confirm context before selecting kubectl config use-context k3d-myapp. For a web crash compare previous logs with db endpoints and db-clients selectors. Check deployment events for probe failures, image errors or memory pressure. Review monitoring events with kubectl -n monitoring describe deploy prometheus-server. Never post credentials or raw environment output. Fix persistent settings through week-5 OpenTofu, PR, deploy gate and week-7/deploy.sh. Avoid deleting volumes.

## Collect
After recovery run bash "$p/install.sh" and gh auth status. Use two more Ubuntu terminals with the same context. Leave one command running in each.

    kubectl -n default port-forward svc/web 8080:8080
    kubectl -n monitoring port-forward svc/prometheus-server 9090:80

Back in the original terminal run

    time bash "$p/collect-evidence.sh"

The matching image must be in local Docker. If absent locate the original build before scanning. Compare runtime and Docker IDs using build records when digest types differ. The first database download can take extra time. A failed command leaves partial evidence. Review run.txt and rerun after fixing the error. A completed run can still contain failed controls. Review branch rules manually if API access fails or classic protection also applies.

## Review and submit
Use paths relative to the selected evidence/<UTC-run>/ folder. Replace Pending with Pass, Fail or Accepted Risk only after review. Prefix evidence paths with the reviewed folder. Record exceptions with Elena's approval and retest date. Check reports for private values before staging. If sanitizing, regenerate hashes on the sanitized copy. Keep failed runs private. Save a separate VM snapshot named week11-healthy after all checks pass using VirtualBox Snapshots. The reports alone cannot restore the VM.

    git add capstone/cybersecurity-governance/*.sh capstone/cybersecurity-governance/*.md capstone/cybersecurity-governance/controls.csv docs/qa-report-final.md
    # Set RUN to the reviewed folder name first
    git add "$p/evidence/${RUN:?set RUN first}"
    git diff --cached --stat
    git commit -m "Week 11 Harborlight security kickoff and baseline evidence"
    git push -u origin week11-kickoff
    gh pr create --title "Week 11 Cybersecurity and Governance kickoff" --body "Review the checkpoint, baseline scans, control matrix, risks and QA plan. See RUNBOOK.md for reproduction."

Week 12 remediate and compare scans. Week 13 repeat on a clean VM and log rebuild gaps. Week 14 demonstrate the findings, policy decisions and recovery.

## Local test prerequisites
On native k3s confirm the correct context and export AUDIT_CONTEXT with that exact name. Skip k3d commands there. The collector expects the same local Docker build and a checked-out full course repo. The network check creates a temporary web-image client and deletes it on exit. Confirm the DB listens on 5432 and web has python. Inspect the actual connection results, approved connections and selectors before deciding C21–22. A db-clients restriction alone does not establish namespace default denial. Review any leftover audit-deny pod after interruption.

Include policies/, TOOL-VERSIONS.txt, requirements.txt, the merged root README and reviewed docs in staging. Retain separate before and after folders. Run the network test only in the course lab.
