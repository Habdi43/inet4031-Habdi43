## How to run this

Harborlight uses statustracker to track incidents. The audit package connects the release, cluster checks and scan results to customer controls. Start with [the runbook](capstone/cybersecurity-governance/RUNBOOK.md). Review [QA](docs/qa-report-final.md) before collecting. Keep earlier course README sections when integrating this section.

### Rebuild on a fresh VM

1. Keep the original VM. Create a separate Ubuntu VM using the original VirtualBox architecture and a different SSH forwarding port. Clone the full repository. Record the branch and commit. Use the Week 7–9 README steps for Docker, cluster, OpenTofu inputs, deployment, monitoring and backup schedules. Supply credentials outside Git.
2. Confirm the cluster type. For the observed k3d setup import the locally built release with `k3d image import "$IMAGE" -c myapp` before deployment. For native k3s use `docker save "$IMAGE" | sudo k3s ctr images import` instead. Set IMAGE to the unique tag built from the reviewed commit. Use the original course build context and variables.
3. Run the existing deploy gate and week-7/deploy.sh as documented in the course repo. Verify the database, app and monitoring before proceeding. Compare crontab -l with Week 8–9. Do not duplicate jobs.
4. Follow the runbook for installation and evidence. Compare versions, digests, IDs and statuses with the original VM. Log every missing dependency and fix the docs before repeating. Record the successful rebuild and keep the original VM until verification.

The original course repository is required for these steps. This addition does not provision the earlier labs.
