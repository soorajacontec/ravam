# Security Policy

## Supported versions

Only the latest release receives security fixes.

| Version | Supported |
|---|---|
| 1.3.x | Yes |
| Older | No |

## Reporting a vulnerability

Please **do not open a public issue** for security problems.

Report privately through GitHub: go to the [Security tab](https://github.com/soorajacontec/ravam/security/advisories/new) and choose **Report a vulnerability**.

Include:
- what the problem is and which part is affected (web app, service worker, or the Electron desktop app),
- the version and platform,
- steps to reproduce, and the impact you expect.

You can expect a first reply within about 7 days. If the report is confirmed, a fix will be released and you will be credited in the release notes unless you prefer otherwise. Please give a reasonable time to fix the issue before disclosing it publicly.

## Scope

RAVAM runs fully offline, has no accounts and no server, and sends no user data anywhere. Reports are most useful when they concern:

- the Electron app (`app/main.js`): for example, navigation or window-opening behaviour, or anything that exposes Node.js or the file system to page content,
- the service worker (`sw.js`) and what it caches,
- dependencies with known vulnerabilities that affect the shipped app.

The desktop apps are currently **unsigned**. That is known and is not a vulnerability by itself. Download them only from this repository's [releases](https://github.com/soorajacontec/ravam/releases).
