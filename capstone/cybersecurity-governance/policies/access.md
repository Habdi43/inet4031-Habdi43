# Access control
Protect incident records from unauthorized changes. Sam Whitfield owns workload access. Platform engineers apply these rules to web, monitoring and database deployments.

Use named service accounts with only required permissions. Disable unused token mounts. Neither tested identity may delete pods or secrets or create deployments or role bindings in default. Limit database ingress to approved clients. Apply persistent changes by reviewed OpenTofu PR.

After deployment and monthly, compare C15–C18 and C21–C22 with rbac.txt, network.json and traffic.txt. If unexpected access succeeds, notify Sam, restrict the grant or selector and repeat both positive and negative tests. Elena Brandt records the reason, compensating measure and expiry for any exception.
