# PingZen MCP Server — Smithery deployment wrapper
# Uses pre-built image from DockerHub, configured for Smithery hosting.
# Source: https://gitlab.com/dobryj/recorder2025/-/tree/main/projects/pinger/backend/mcp_server
FROM ilyakong/pingzen-mcp:0.9.3

# Smithery sets PORT when launching containers (default 8080)
ENV TRANSPORT=http
ENV PORT=8080

EXPOSE 8080

CMD ["python", "-m", "mcp_server"]
