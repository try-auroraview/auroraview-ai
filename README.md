# AuroraView AI

AI Agent runtime and Python framework for the AuroraView ecosystem (extracted
from `try-auroraview/auroraview` under RFC 0020).

- `crates/auroraview-ai-agent`: Rust multi-provider AI agent runtime with AG-UI / A2UI protocols.
- `packages/auroraview-ai`: Python `auroraview-ai` agent framework built on `pydantic-ai-slim`.

Frontend React agent workspace components live in
[`try-auroraview/auroraview-agent-ui`](https://github.com/try-auroraview/auroraview-agent-ui).

## Quick checks

```powershell
cargo test
cargo clippy --all-targets
```

```powershell
cd packages/auroraview-ai
ruff check src tests
pytest tests -v
```

MIT; see [LICENSE](LICENSE).
