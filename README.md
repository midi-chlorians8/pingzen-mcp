# PingZen MCP Server

Model Context Protocol (MCP) server for [PingZen](https://pingzen.dev) uptime monitoring platform.

**44 tools** | **9 resources** | **3 prompts** | STDIO + Streamable HTTP transports | 22 protocols

## Install

### Remote (recommended)

Connect directly to the hosted endpoint — no install needed:

```json
{
  "mcpServers": {
    "pingzen": {
      "type": "streamable-http",
      "url": "https://pingzen.dev/mcp",
      "headers": {
        "Authorization": "Bearer pz_<your-api-key>"
      }
    }
  }
}
```

### Docker (local)

```json
{
  "mcpServers": {
    "pingzen": {
      "command": "docker",
      "args": ["run", "-i", "--rm",
        "-e", "DATABASE_URL=postgresql+asyncpg://pinger:pinger@host.docker.internal:5435/pinger",
        "-e", "SECRET_KEY=<your-secret>",
        "-e", "MCP_API_TOKEN=<jwt-or-api-key>",
        "ilyakong/pingzen-mcp:0.9.3"
      ]
    }
  }
}
```

### Smithery

[![smithery badge](https://smithery.ai/badge/pingzen-mcp)](https://smithery.ai/server/pingzen/pingzen-mcp)

## Tools (44)

| Category | Tools | Description |
|----------|-------|-------------|
| Monitor | 9 | List, create, update, delete monitors (22 protocols) |
| Alert | 5 | Configure alerts (10 channels: email, telegram, slack, discord, etc.) |
| Incident | 4 | Track and resolve incidents |
| Status Page | 5 | Create public status pages |
| Heartbeat | 6 | Monitor cron jobs and scheduled tasks |
| Telegram Group | 3 | Link Telegram groups for alerts |
| Auth & Self-Service | 9 | Register, login, API keys, workspaces |
| Monitor Group | 4 | Organize monitors into groups |

## Modes

| Mode | MCP_API_TOKEN | Data Source | Use Case |
|------|---------------|-------------|----------|
| **Live** | Set (JWT or `pz_` key) | PostgreSQL + Redis | Production |
| **Auth** | Not set | PostgreSQL | STDIO — register/login via tools |
| **Test** | Not set | Mock data | Demos, development |

## Resources (9)

| URI | Description |
|-----|-------------|
| `pinger://monitors` | All monitors with status |
| `pinger://alerts` | Alert configurations |
| `pinger://incidents` | All incidents |
| `pinger://status-pages` | Status pages |
| `pinger://workspaces` | Workspaces |
| `pinger://monitor/{id}` | Single monitor details |
| `pinger://monitor/{id}/checks` | Check history |
| `pinger://incident/{id}` | Incident details |
| `pinger://status-page/{id}` | Status page details |

## Prompts (3)

| Prompt | Description |
|--------|-------------|
| `analyze_performance` | Performance trends and anomaly detection |
| `troubleshoot_downtime` | Root cause analysis from failed checks |
| `sla_report` | SLA compliance report |

## Registry

- [MCP Registry](https://registry.modelcontextprotocol.io) — `dev.pingzen/mcp`
- [Smithery](https://smithery.ai/server/pingzen/pingzen-mcp)
- [mcp.so](https://mcp.so)
- [Glama](https://glama.ai/mcp/servers)
- [PulseMCP](https://pulsemcp.com)

## Links

- [PingZen](https://pingzen.dev) — Production
- [Documentation](https://pingzen.dev/docs)
- [Source Code](https://gitlab.com/dobryj/recorder2025/-/tree/main/projects/pinger/backend/mcp_server)
- [Docker Hub](https://hub.docker.com/r/ilyakong/pingzen-mcp)

## License

MIT
