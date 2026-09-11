# PageCrawl Relay add-on for Home Assistant

Run your PageCrawl monitors through your own internet connection using a machine
that is already on. This repository packages the
[PageCrawl Relay client](https://github.com/pagecrawl/pagecrawl-relay) for Home
Assistant. The client source is maintained in that separate public repository.

## Install

You need Home Assistant OS, a PageCrawl account with access to Relays, and an
outbound internet connection. Home Assistant now calls add-ons
[apps](https://www.home-assistant.io/apps/).

1. Open **Settings → Apps → Install app → ⋮ → Repositories** and add
   `https://github.com/pagecrawl/hass-relay-addon`.
2. Install **PageCrawl Relay**.
3. In PageCrawl, open **Settings → Relays → Add machine** and copy the token.
4. Paste it into the app's **Configuration** tab and save.
5. Start the app, enable **Start on boot**, and check its **Log** tab.
6. Set a monitor's **Location** to this machine or **Any of my machines**.

Older Home Assistant versions call the menu **Add-ons → Add-on Store**. See the
[repository installation guide](https://www.home-assistant.io/common-tasks/os/#installing-a-third-party-app-repository)
if the app does not appear.

The app runs a self-check on startup. For options, bandwidth estimates and
troubleshooting, read [the user guide](pagecrawl_relay/DOCS.md), also available in
Home Assistant's **Documentation** tab.

## Network access and privacy

- The relay connects outward and publishes no ports. No router forwarding or
  Home Assistant ingress is needed.
- It carries checks assigned to your relay. Public sites see your connection's
  public IP address.
- The client refuses private, loopback and link-local destinations and known
  cloud metadata addresses. It does not provide access to private intranets.
- The app requests no Home Assistant API access, devices, privileged permissions
  or host networking.
- HTTPS stays encrypted between PageCrawl and the destination. Plain HTTP does
  not have that protection. Destination hostnames and IP addresses remain visible
  to the relay.

If this machine is unavailable or reaches its monthly limit, the monitor follows
its configured relay fallback setting. Check that setting if the source IP matters.

## Build and inspect

The [Dockerfile](pagecrawl_relay/Dockerfile) compiles the client from a pinned public
release. The app version is in [config.yaml](pagecrawl_relay/config.yaml), and
`RELAY_VERSION` in the Dockerfile identifies the client version. Changing this
repository alone does not update the pinned client release.

With Docker installed, build an AMD64 image from this repository's root:

```sh
docker build --platform linux/amd64 \
  --build-arg BUILD_FROM=ghcr.io/home-assistant/amd64-base:3.24 \
  -t pagecrawl-relay-addon ./pagecrawl_relay
```

For another architecture, use the matching platform and base image from
[build.yaml](pagecrawl_relay/build.yaml). The build downloads public images and Go
modules. Runtime configuration is supplied by Home Assistant; to test the app
there, follow the official [local app testing guide](https://developers.home-assistant.io/docs/apps/testing/)
with the `pagecrawl_relay` directory.

## Help and license

For setup help, contact [PageCrawl support](mailto:support@pagecrawl.io). Report
packaging bugs in [this repository's issues](https://github.com/pagecrawl/hass-relay-addon/issues).
Remove tokens and private destination details before sharing logs. Report security
issues privately to support.

The app packaging and relay client are [MIT licensed](LICENSE).
