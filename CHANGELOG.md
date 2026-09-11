# Changelog

## Unreleased

- Update base images to Alpine 3.24 on AMD64/ARM64 and 3.22 on ARMv7, and build
  with Go 1.27.1.
- Correct the startup warning to describe the configured fallback policy.
- Update Home Assistant Apps setup instructions and clarify network access,
  HTTP privacy and fallback behavior.

Note: The client remains pinned to `v0.1.4`. New client security and settings
changes require a future client release and an add-on pin update.

## 1.0.2

Reports the real client version instead of `dev`, so Settings then Relays can tell you
which build a box is running, and pins the client version the add-on builds rather
than tracking `latest`. Picks up the client fix that stopped the settings page from
rendering at all.

## 1.0.1

Fixes the add-on failing to start with
`s6-overlay-suexec: fatal: can only run as pid 1`.

The Home Assistant base images use s6-overlay as their init, which has to be PID 1.
Without `init: false` the Supervisor puts Docker's own init in front of it, so s6
found itself demoted and stopped at once. Also points the documentation link at the
real help article instead of a page that did not exist.

## 1.0.0

First release. Runs the PageCrawl Relay client as a Home Assistant add-on:
outbound only, no ports, no Home Assistant API access, with a self-check on every
start so the log says what is wrong rather than failing silently.
