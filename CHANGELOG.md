# Changelog

## 1.0.6

- Upgrade the relay client to v0.1.15 and build it with Go 1.27.5, which fixes further
  standard library vulnerabilities. Existing tokens remain valid.

## 1.0.5

- Upgrade the relay client to v0.1.14. It refuses public addresses that lead back into
  the network the add-on runs on, as far as its container can see them, and more
  reserved address ranges. A DNS proxy in "fake IP" mode (every name answering with a
  198.18.x.x address) makes every site unreachable; turn that mode off for this host.
  Existing tokens remain valid.
- Build the relay client with Go 1.27.3, which includes standard library security fixes.

## 1.0.4

- Upgrade the relay client to v0.1.7. A token the gateway has refused is now
  reported in the log as needing replacement, instead of being retried as though
  the connection had merely dropped. Existing tokens remain valid.
- The self-check keeps the public exit address it finds, so the address monitored
  sites see is reported rather than discovered and discarded.

## 1.0.3

- Upgrade the relay client to v0.1.5 with stronger destination checks, bounded
  connections and queued traffic, and safer token handling. Existing tokens remain valid.
- Verify authentication during startup self-checks without interrupting an active relay.
- Correct the startup warning to describe the configured fallback policy.
- Refresh container base images and setup documentation, with installation badges
  and links to PageCrawl's relay guide and Knowledge Center.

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
