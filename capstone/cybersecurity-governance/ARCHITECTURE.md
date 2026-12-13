# Harborlight audit flow
The November baseline showed k3d on Ubuntu. Verify the active context before collecting. The collector runs as the VM user. Persistent fixes follow the course pipeline.

```mermaid
flowchart TD
  R[Git repository] --> G[PR and deploy gate]
  subgraph VM[Ubuntu VM]
    G --> D[deploy.sh and OpenTofu]
    subgraph K[k3d myapp]
      W[Flask web] -->|db-clients| B[Database]
      P[Prometheus]
    end
    D --> W
    D --> B
    W -->|health| C[Evidence collector]
    P -->|up query| C
    S[Local Docker image and scanners] --> C
    C --> E[Dated reports and hashes]
  end
  R --> S
  E --> M[Controls and risk review]
```
