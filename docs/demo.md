# Five-minute recording plan
- 0:00–0:45 Show the new VM, clean clone, commit and recorded rebuild steps. Explain the customer renewal.
- 0:45–1:15 Show Ready pods, health and Prometheus. Start the timed collector live. Keep the output folder visible.
- 1:15–2:15 Open C15 and its dated rbac.txt. Explain predicted versus observed permissions.
- 2:15–3:15 Compare image tags, vulnerability IDs and counts before and after the gated PR. Explain unresolved critical findings.
- 3:15–4:15 Show one genuine accepted risk, owner, approval, expiry and compensating control. Never claim approval without a record.
- 4:15–5:00 Show the new folder, elapsed time, hashes, one rebuild gap and retest. Rehearse with a warm scanner cache.

## Google Doc discussion draft
1. A clean scan only covers the scanned build, rules and database at that time. The early web failure illustrates why service checks matter too. Add actual report counts.
2. Choose a remaining finding after triage. Sam documents exposure and the workaround. Elena reviews customer obligations and signs any time-limited exception with the business owner.
3. Show a failed row with its dated evidence, consequence, temporary protection, named owner and retest date. Keep it failed until the retest supports a change.
4. CI repeats checks on changes. Audit evidence also identifies the deployed version, test time, decisions and follow-up results.
5. Block confirmed exposed credentials, unapproved critical vulnerabilities and unauthorized access. Warn on lower-impact hardening advice with owners and deadlines.
