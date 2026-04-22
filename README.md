# Safari DNR Priority Repro

Minimal Safari Web Extension demonstrating a suspected `declarativeNetRequest` priority bug on macOS Safari.

## The bug

Two dynamic DNR rules are registered:

| Rule | Priority | Action | Domains |
|------|----------|--------|---------|
| 1 | **2 (higher)** | `allowAllRequests` | `example.com` |
| 2 | 1 (lower) | `redirect` to `https://google.com` | `example.com`, `example.org`, `iana.org` |

Per the [Chrome `declarativeNetRequest` rule-priority docs](https://developer.chrome.com/docs/extensions/reference/api/declarativeNetRequest#implementation-matching-algorithm), the highest-priority matching rule wins, rule 1 should win for `example.com`.

**Observed on Safari:** Navigating to `https://example.com/` is redirected to `https://google.com` — Rule 2 fires even though Rule 1 has strictly higher priority.

## Requirements

- Xcode 15 or newer
- macOS 13 or newer
- A Safari version with Web Extension support (Safari 16.4+ recommended for `service_worker` MV3 backgrounds; this project uses the `scripts` background form, which works on older Safari too).

## How to run

1. Open `SafariDnrPriority.xcworkspace` in Xcode.
2. For both targets (`SafariDnrPriorityHost` and `DnrProbeWebExtension`): in **Signing & Capabilities**, select your own development team.
3. Select the `SafariDnrPriorityHost` scheme and press ⌘R.
4. The host app opens to a single empty window with a hint label. Leave it running.
5. In Safari: **Settings → Extensions**. Enable **DNR Probe**. Grant it permission for `example.com`, `example.org`, and `iana.org` (Always Allow on Every Website is the simplest option).

## Expected vs observed

| URL | Expected | Observed on Safari |
|-----|----------|--------------------|
| `https://example.com/` | loads (Rule 1 whitelist wins) | redirected to `https://google.com` (BUG) |
| `https://example.org/` | redirected to `https://google.com` | redirected to `https://google.com` (correct) |
| `https://iana.org/` | redirected to `https://google.com` | redirected to `https://google.com` (correct) |
