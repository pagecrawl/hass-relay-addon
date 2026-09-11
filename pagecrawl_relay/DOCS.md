# PageCrawl Relay

Use your Home Assistant machine's internet connection for selected PageCrawl
monitors. Public sites see your connection's public IP address. The relay cannot
monitor private intranets or other devices on your local network.

## Setup

1. In PageCrawl, open **Settings → Relays → Add machine** and copy the token.
2. In this app's **Configuration** tab, paste the token and save.
3. Start the app and enable **Start on boot**.
4. Read the **Log** tab for the startup self-check.
5. In PageCrawl, set a monitor's **Location** to this machine or
   **Any of my machines**.

If the app is not installed yet, follow the
[repository installation instructions](https://github.com/pagecrawl/hass-relay-addon#install).
Current Home Assistant versions list add-ons under **Settings → Apps**.

## Options

| Option | Meaning |
|---|---|
| `token` | Required. Copy it from PageCrawl's Settings → Relays. Keep it private. |
| `gateway` | Leave empty for PageCrawl. Set only for a trusted custom gateway; use a `wss://` URL. |
| `verbose` | Log additional destination failures, including DNS failures. Usually leave disabled. |

Save and restart the app after changing an option. To disconnect it, stop the app.
To remove access permanently, also remove the machine or revoke its token in
PageCrawl.

## Network access and privacy

The app opens no inbound ports and requests no Home Assistant API access, devices,
privileged permissions or host networking. The client checks destinations and
refuses private, loopback and link-local addresses and known cloud metadata
addresses. No router forwarding is required.

HTTPS traffic remains encrypted between PageCrawl and the destination. Plain HTTP
traffic is unencrypted. The relay can see destination hostnames, IP addresses and
traffic sizes. It does not store page content.

## Bandwidth and fallback

Relayed traffic uses both your download and upload allowance. A rough monthly
estimate is `monitors × checks per month × page size × 2`. For example, a 2 MB page
checked hourly for 30 days uses about 2.9 GB across both directions. Page resources,
retries and protocol overhead can change the actual usage.

Set a monthly limit for the machine in **Settings → Relays** if your connection is
metered. If the limit is reached or the relay is offline, checks follow the
monitor's configured relay fallback setting. Fallback can use a different source
IP; disabling it can cause checks to fail while the relay is unavailable.

The relay does not run a browser. CPU and memory usage depend on concurrent
connections and traffic; use Home Assistant's resource display to measure your
workload. Slow upload speeds can also make checks take longer.

## Troubleshooting

| Symptom | What to check |
|---|---|
| App stops immediately | Confirm a token is saved in Configuration and read the log. |
| Gateway rejects the token | The token may be wrong or revoked. Enrol the machine again and replace it. |
| Machine is Offline in PageCrawl | Start the app and check the self-check results for DNS or outbound connection failures. |
| Connected, but checks use another address | Check the monitor's Location, monthly limit and fallback setting. |
| Self-check cannot verify authentication | Check the connection and that the client and gateway support the same diagnostic protocol. |
| Some page content is missing | DNS filtering, such as Pi-hole or AdGuard, may block resources needed by the page. Review the affected domains. |

For help, contact [PageCrawl support](mailto:support@pagecrawl.io). Include the app
version and relevant log messages, with tokens and private destination details
removed. The [public client source](https://github.com/pagecrawl/pagecrawl-relay)
includes the destination checks in `guard.go`.
