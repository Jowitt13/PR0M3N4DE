# Contributing to PR0M3N4DE

Thank you for your interest in PR0M3N4DE.

## Governance & Merge Policy (Solo-Maintainer)

- The repository owner (`Jowitt13`) has **sole review, approval, and merge authority**. The legacy two-maintainer approval lock and the 219-file static `PUBLIC-DISTRIBUTION-MANIFEST.json` / byte-identical `README.zh-CN.md` sync rules have been retired.
- Documentation uses `README.md` (Simplified Chinese) and `README.en.md` (English) only; LF line endings are enforced automatically via `.gitattributes`.
- Release integrity checksums (`.sha256`) are published per release archive on **GitHub Releases**, rather than tracked in a full-repository static file manifest.
- **AI agent guardrail**: automated agents must never push directly to `main`, merge pull requests, or publish release tags without explicit human authorization from the repository owner.

## Never Submit

Do not include any of the following in a contribution:

- private project materials, client CAD/BIM files, or real-project records;
- credentials, API keys, private signing keys, or local personal paths;
- third-party copyrighted media whose rights have not been confirmed.

## Pull Request Process

1. Open a focused pull request describing the change and exact verification performed.
2. Report honestly what commands ran and what passed or was skipped.
3. The repository owner (`Jowitt13`) reviews and merges directly once checks pass.
