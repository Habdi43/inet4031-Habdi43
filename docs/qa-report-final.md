# Harborlight | Week 11 QA plan
See the dated results below. Record actual result, UTC folder, reviewer and discrepancy for each run.

|Test|Procedure|Expected|
|---|---|---|
|Recovery|Run diagnose.sh after startup. Verify both rollouts and both forwarded URLs.|Nodes Ready, web and DB available, server 2/2, successful health response and nonempty up query.|
|Coverage|Compare image.txt to the deployed build and inspect scanner targets.|Same build, week-5 Terraform parsed, full Git history scanned. Missing reports block signoff.|
|Authorization|Review all eight rbac.txt lines.|Two distinct identities, four denials each. An API error is inconclusive.|
|Network A|Use network.sh to compare web and an unapproved pod against the DB service.|Web connects. Unapproved TCP request times out.|
|Network B|Repeat against the DB pod IP and target port directly.|Same result. Verify policy selection. Refusal or setup failure is inconclusive.|
|Repeatability|Collect twice and run sha256sum -c SHA256SUMS in each folder.|Distinct folders, valid hashes, exit=0, under 300 seconds on warm cache.|
|Remediation|Repeat on the fixed image and compare count.txt and vulnerability IDs.|At least one fewer HIGH/CRITICAL or written justification. Register every remaining CRITICAL.|

Author and tester sign-off after review and execution: __________ / __________ / date __________

### December 12, 2026 | Original Ubuntu VM
I verified both nodes, the web and database pods, the health response and Prometheus. Gitleaks returned zero results. Checkov passed 65 checks and failed 24. Trivy reported zero configuration findings. The tools test different rules.

I rebuilt the web image and reduced high and critical findings from 57 to 56. The new image had zero critical findings. OpenTofu validation passed. Deployment of v3 still needs confirmation.

All eight permission checks matched my predictions. The web pod reached both database addresses. The test pod received connection refused on both. C21 and C22 fail the exact timeout prediction. Neither attempt established a connection. Policy attribution remains inconclusive.

Pending work includes repeat collection, pipeline deployment, post-deployment verification, fresh VM rebuild and final sign-off.
