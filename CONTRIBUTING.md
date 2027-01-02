# Contributing to `Liebreich-Software/homebrew-tap`

Thank you for helping improve **Liebreich Software Homebrew Tap**! We keep all Liebreich Software tools deterministic, fast, zero-bloat, and easy to audit.

## Quick Local Verification
Before opening a Pull Request, run the repository's native check suite:

```bash
ruby -c Formula/*.rb && brew audit --strict liebreich-software/tap/xrechnung-cli liebreich-software/tap/zeroci liebreich-software/tap/liebreich-mcp-compliance
```

## Engineering & Compliance Standards
1. **Zero Bloat / Minimal Dependencies:** Preserve our zero-dependency / stdlib-first architecture wherever possible. Do not add third-party telemetry, analytics beacons, or unnecessary runtime packages.
2. **Zero-Egress & Safety Invariants:** Every new parser or rule must include a **RED -> GREEN** regression test (an intentionally broken/malicious fixture that fails closed before the fix and passes cleanly after).
3. **Anonymized Synthetic Fixtures Only:** Every formula bump must reference a tagged release archive with a locally verified `sha256sum` digest.
4. **Honest Scope:** Clearly distinguish authoritative external standards (e.g., KoSIT v1.6.3 Schematron) from supplemental local pre-checks.

## What Makes a High-Impact Issue or PR
- Reproducible edge cases in macOS/Linux Homebrew formula updates, binary symlink behavior, or new Liebreich zero-egress CLI formulas
- Exact error messages, rule IDs, and minimal anonymized input samples
- False-positive or false-negative test cases with expected exit codes

## Security, Procurement & Demos
- **Security Disclosure:** See [SECURITY.md](SECURITY.md) (never post exploit payloads or real invoices in public issues).
- **Enterprise Trust Pack:** [1-Page AVV PDF](https://liebreichsoftware.com/assets/docs/liebreich-zero-egress-security-avv-2027.pdf) · [2-Page CAIQ-Lite PDF](https://liebreichsoftware.com/assets/docs/liebreich-enterprise-caiq-lite-2027.pdf) · [CycloneDX 1.5 SBOM JSON](https://liebreichsoftware.com/assets/docs/liebreich-sbom-index-2027.json)
- **Live Walkthroughs:** [15s XRechnung KoSIT & ZeroCI Walkthroughs (MP4)](https://liebreichsoftware.com/assets/demos/demo_02_zeroci_offline_scanner.mp4) · [Animated WebP](https://liebreichsoftware.com/assets/demos/demo_02_zeroci_offline_scanner.webp) · [Support](https://liebreichsoftware.com/support.html)
