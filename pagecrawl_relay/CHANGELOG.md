# Changelog

## Unreleased

- Update the Go toolchain and Home Assistant base images.
- Clarify setup, network access, fallback behavior and local builds.
- Keep the client pinned to `v0.1.4`. Unreleased client changes require a future
  client release and an explicit add-on pin update.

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
