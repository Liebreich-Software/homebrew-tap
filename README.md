# Liebreich Software Homebrew Tap

Official Homebrew formulas for Liebreich Software's zero-egress EU compliance, CI/CD security, and e-invoicing CLIs.

```bash
brew tap liebreich-software/tap
```

## Available Formulas

| Formula | Version | Binaries | Install |
|---|---:|---|---|
| **`xrechnung-cli`** | `1.0.3` | `xrechnung-cli`, `xrechnung-check` | `brew install liebreich-software/tap/xrechnung-cli` |
| **`zeroci`** | `1.2.0` | `zeroci-audit`, `zeroci` | `brew install liebreich-software/tap/zeroci` |
| **`liebreich-mcp-compliance`** | `1.6.0` | `liebreich-mcp-compliance`, `liebreich`, `xrechnung-en16931-check` | `brew install liebreich-software/tap/liebreich-mcp-compliance` |

## 1. `xrechnung-cli` (XRechnung 3.0.2 · ZUGFeRD 2.3 · EN 16931)

100% zero-egress e-invoice validator with BigInt cent math, SARIF 2.1.0, and JUnit XML reports.

```bash
brew install liebreich-software/tap/xrechnung-cli
xrechnung-cli --help
```

- Web validator & KoSIT compliance reports: https://liebreichsoftware.com/tools/de/xrechnung-zugferd-pruefen/?src=homebrew
- Source repository: https://github.com/Liebreich-Software/xrechnung-cli

## 2. `zeroci` (Offline GitHub Actions, Dockerfile & Compose Security Auditor)

100% offline CI/CD and container security auditor with 26 deterministic rules and SARIF 2.1.0 export.

```bash
brew install liebreich-software/tap/zeroci
zeroci-audit --repo . --format sarif --fail-on error
```

- Product page & IDE extensions: https://liebreichsoftware.com/apps/zeroci/
- Source repository: https://github.com/Liebreich-Software/zeroci

## 3. `liebreich-mcp-compliance` (15-Tool EU Compliance CLI, Ed25519 Verifier & Stdio MCP Bridge)

Zero-dependency CLI, local XRechnung validator, Ed25519 attestation verifier, and stdio MCP bridge.

```bash
brew install liebreich-software/tap/liebreich-mcp-compliance
liebreich --help
```

- Agent docs & remote MCP endpoint: https://liebreichsoftware.com/agents/
- Source repository: https://github.com/Liebreich-Software/liebreich-mcp-compliance
