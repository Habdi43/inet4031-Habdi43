# Secrets handling
Prevent disclosure through source code, logs and audit reports. Sam Whitfield owns response. Engineers keep passwords, tokens, kubeconfigs and private variable files outside Git.

Run a redacted history check before each release and review new commits in CI. Stop publication on a credible leak. Revoke or rotate the credential first, remove exposed copies and review use. Coordinate any history cleanup with the repository owner. Preserve only sanitized evidence.

Review C09 against history.json. Link each finding by fingerprint to its disposition and retest date. Document why a false positive is harmless. Elena Brandt reviews disputed findings and any time-limited exceptions. An active leaked credential must be revoked.
