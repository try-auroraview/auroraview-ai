# AuroraView AI

[try-auroraview](https://github.com/try-auroraview) · [Website](https://try-auroraview.github.io/) · [Core Repo](https://github.com/try-auroraview/auroraview) · [Agent UI](https://github.com/try-auroraview/auroraview-agent-ui) · [MCP](https://github.com/try-auroraview/auroraview-mcp) · [llms.txt](https://try-auroraview.github.io/llms.txt)

AI Agent runtime and Python framework for the AuroraView ecosystem (extracted
from [`try-auroraview/auroraview`](https://github.com/try-auroraview/auroraview)
under RFC 0020).

## Packages

| Path | Language | Responsibility |
| --- | --- | --- |
| [`crates/auroraview-ai-agent`](crates/auroraview-ai-agent) | Rust | Multi-provider AI agent runtime with AG-UI / A2UI protocol support |
| [`packages/auroraview-ai`](packages/auroraview-ai) | Python | Python `auroraview-ai` agent framework built on `pydantic-ai-slim` ([English](packages/auroraview-ai/README.md) · [中文](packages/auroraview-ai/README_zh.md)) |

Host-independent React agent workspace components live in
[`try-auroraview/auroraview-agent-ui`](https://github.com/try-auroraview/auroraview-agent-ui).
MCP transport and host tool contracts live in
[`try-auroraview/auroraview-mcp`](https://github.com/try-auroraview/auroraview-mcp).

## Quick checks

```shell
vx just@1.59.0 rust-check
vx just@1.59.0 python-check
vx just@1.59.0 python-check 3.11.15
```

CI uses [`vx`](https://github.com/vx-org/vx) and runs the same checks on Linux
and Windows. The Rust toolchain is pinned in `rust-toolchain.toml`; Python
checks use VX-managed interpreters and isolated `uv` environments.

## License

MIT; see [LICENSE](LICENSE).
