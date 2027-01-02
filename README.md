# Liebreich Software Homebrew Tap

[![PyPI](https://img.shields.io/pypi/v/liebreich?style=flat-square&color=3776AB)](https://pypi.org/project/liebreich/)
[![npm](https://img.shields.io/npm/v/liebreich-mcp-compliance?style=flat-square&color=cb3837)](https://www.npmjs.com/package/liebreich-mcp-compliance)
[![ZeroCI CI](https://github.com/Liebreich-Software/zeroci/actions/workflows/ci.yml/badge.svg)](https://github.com/Liebreich-Software/zeroci/actions/workflows/ci.yml)

Official Homebrew formulas for Liebreich Software's zero-egress EU compliance, CI/CD security, and e-invoicing CLIs.

> **Enterprise Procurement & Security Review:** [1-Page Zero-Egress Security & GDPR AVV (PDF, 97 KB)](https://liebreichsoftware.com/assets/docs/liebreich-zero-egress-security-avv-2027.pdf) · [2-Page CAIQ-Lite v4.0.3 (PDF, 125 KB)](https://liebreichsoftware.com/assets/docs/liebreich-enterprise-caiq-lite-2027.pdf) · [CycloneDX 1.5 SBOM Index (JSON)](https://liebreichsoftware.com/assets/docs/liebreich-sbom-index-2027.json) · [15s XRechnung Demo MP4](https://liebreichsoftware.com/assets/demos/demo_01_xrechnung_kosit_pdf.mp4) · [15s ZeroCI Demo MP4](https://liebreichsoftware.com/assets/demos/demo_02_zeroci_offline_scanner.mp4) · [SECURITY.md](SECURITY.md)

![ZeroCI 15s Offline CLI Walkthrough](https://liebreichsoftware.com/assets/demos/demo_02_zeroci_offline_scanner.webp)

```bash
brew tap liebreich-software/tap
```

## Available Formulas

| Formula | Version | Binaries | Install |
|---|---:|---|---|
| **`xrechnung-cli`** | `1.0.3` | `xrechnung-cli`, `xrechnung-check` | `brew install liebreich-software/tap/xrechnung-cli` |
| **`zeroci`** | `1.2.1` | `zeroci-audit`, `zeroci` | `brew install liebreich-software/tap/zeroci` |
| **`liebreich-mcp-compliance`** | `1.6.1` | `liebreich-mcp-compliance`, `liebreich`, `xrechnung-en16931-check` | `brew install liebreich-software/tap/liebreich-mcp-compliance` |

## 1. `xrechnung-cli` (XRechnung 3.0.2 · ZUGFeRD 2.3 · EN 16931)

100% zero-egress e-invoice validator with BigInt cent math, SARIF 2.1.0, and JUnit XML reports.

```bash
brew install liebreich-software/tap/xrechnung-cli
xrechnung-cli --help
```

- Web validator & KoSIT compliance reports: https://liebreichsoftware.com/tools/de/xrechnung-zugferd-pruefen/?src=homebrew
- Source repository: https://github.com/Liebreich-Software/xrechnung-cli

## 2. `zeroci` (Offline GitHub Actions, AI-Reviewer CI, Dockerfile & Compose Security Auditor)

100% offline CI/CD and container security auditor with 28 deterministic rules (including 2027-01 AI-Reviewer CI supply-chain rules) and SARIF 2.1.0 export.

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

## Cross-Platform Zero-Install Alternatives (`npx`, `uvx`, GitHub Actions)

| Ecosystem | Command / Action |
|---|---|
| **Python (`PyPI liebreich 1.3.1`)** | `uvx liebreich xrechnung ./invoice.xml` · `uvx liebreich zeroci .` · `uvx liebreich mcp` |
| **Node.js (`npm 1.6.1`)** | `npx -y liebreich-mcp-compliance xrechnung-local ./invoice.xml` |
| **GitHub Actions** | `Liebreich-Software/zeroci@v1` (`v1.2.1`) · `Liebreich-Software/xrechnung-kosit-action@v1` (`v1.1.1`) · `Liebreich-Software/eu-compliance-action@v2` (`v2.0.4`) |
