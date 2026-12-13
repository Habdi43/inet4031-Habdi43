# Fresh VM gap log
Status: untested. Record VM architecture, UTC date, commit and starting instructions. Keep the original VM until the second collection passes.

|Step|Expected|Observed error|Cause|Fix and PR|Retest evidence|Owner|
|---|---|---|---|---|---|---|

Check image import, external variables, permissions, port forwards, cron jobs and tool versions. For each failure reproduce it, update the setup instructions and retest from a clean state. Compare each control to the new evidence folder.
