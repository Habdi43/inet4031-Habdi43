# Harborlight risk register
Before and target after treatment are estimates. Likelihood × impact on 1–5 scales (rare to likely and minor to severe). All treatments open. Sam Whitfield owns technical changes. Elena Brandt approves exceptions. Record observed residual risk after retesting.

|Risk and business impact|Before|Target after|Owner|Treatment and verification|
|---|---|---|---|---|
|R1 Web crash delays incident updates|4×5=20|2×5=10|Sam Whitfield|Check previous logs and DB connectivity. Fix confirmed cause through deployment gate. Repeat C02–03.|
|R2 Partial monitoring hides outages|4×4=16|2×4=8|Sam Whitfield|Review container events and readiness. Restore scrape coverage C04–05.|
|R3 Wrong image gives misleading assurance|3×4=12|1×4=4|Sam Whitfield|Use unique tags and compare build digests C06.|
|R4 Vulnerable dependencies expose records|3×5=15|2×5=10|Sam Whitfield|Update affected packages and rescan C07–08.|
|R5 Leaked keys permit unauthorized access|3×5=15|1×5=5|Sam Whitfield|Revoke and rotate exposed values. Review redacted history C09.|
|R6 Unreviewed changes interrupt service|3×4=12|1×4=4|Elena Brandt|Require review and passing CI on main through a protected PR.|
|R7 Excess privileges allow workload tampering|3×5=15|1×5=5|Sam Whitfield|Separate service accounts and reduce grants C13 C15–16.|
|R8 Unexpected clients reach database|3×5=15|1×5=5|Sam Whitfield|Restrict ingress in OpenTofu and run both negative QA tests C17–18.|
|R9 Missing audit proof jeopardizes renewal|4×4=16|1×4=4|Elena Brandt|Review dated evidence and verify checksums C19–20.|

## Review after the v3 build
The combined HIGH and CRITICAL count fell from 57 to 56. All 56 remaining findings were HIGH. R4 stays open pending dependency review and deployment. The v3 inventory contains 97 components. R7 has eight expected denials. R8 stays open because two refusals differed from predicted timeouts. No exception has been approved.
