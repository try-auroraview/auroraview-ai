# AuroraView AI

AI Agent runtime and Python framework for the AuroraView ecosystem (extracted
from `try-auroraview/auroraview` under RFC 0020).

- `crates/auroraview-ai-agent`: Rust multi-provider AI agent runtime with AG-UI / A2UI protocols.
- `packages/auroraview-ai`: Python `auroraview-ai` agent framework built on `pydantic-ai-slim`.

Frontend React agent workspace components live in
[`try-auroraview/auroraview-agent-ui`](https://github.com/try-auroraview/auroraview-agent-ui).

## Quick checks

```shell
vx just@1.59.0 rust-check
vx just@1.59.0 python-check
vx just@1.59.0 python-check 3.11.15
```

CI uses VX 0.9.34 and runs the same checks on Linux and Windows. The Rust
toolchain is pinned in `rust-toolchain.toml`; Python checks use VX-managed
interpreters and isolated uv environments.

MIT; see [LICENSE](LICENSE).
