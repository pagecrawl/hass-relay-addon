# PageCrawl Relay add-on for Home Assistant

Home Assistant usually runs on hardware that is already on all the time, on a home
connection. That is exactly what a relay wants to be, so if you have Home Assistant
you already have the ideal machine for this.

## Install

1. In Home Assistant: **Settings → Add-ons → Add-on Store → ⋮ → Repositories**,
   and add:

   ```
   https://github.com/pagecrawl/hass-relay-addon
   ```

2. Install **PageCrawl Relay** from the store.
3. In PageCrawl: **Settings → Relays → Add machine**. Copy the token.
4. Back in the add-on's **Configuration** tab, paste the token and save.
5. Start the add-on, and turn on **Start on boot**.

The **Log** tab runs a self-check on every start, so if something is wrong it says
what in plain language rather than failing silently.

## What it does

Your PageCrawl checks leave from your home connection instead of PageCrawl's
proxies. That matters for pages only your network can reach: an intranet, a portal
that allows your IP, or a site that only serves your country.

In PageCrawl, set a monitor's Location to this machine (or **Any of my machines**)
to use it. Anything you do not point at it keeps using PageCrawl's proxies.

## What it does not do

- **It opens no ports.** The add-on dials out; nothing connects to it. There is
  nothing to forward on your router and no ingress to configure.
- **It cannot reach your network.** Every destination is resolved and checked before
  a connection is made, and your own network is refused: your router, your NAS, your
  other Home Assistant services, cloud metadata addresses. This is enforced on your
  hardware, not on PageCrawl's side.
- **It has no access to Home Assistant.** No API access, no devices, no host
  network. It needs the internet and nothing else, and the manifest says so.
- **It cannot read the pages.** The encryption runs between PageCrawl and the site;
  this only moves the bytes.

The client is MIT licensed and small enough to read in an afternoon. The file that
decides what may be reached is `guard.go`.

## Options

| Option | Meaning |
|---|---|
| `token` | The token from Settings → Relays. Required. |
| `gateway` | Only for a self-hosted PageCrawl. Leave empty otherwise. |
| `verbose` | Log every destination, including ones that did not resolve. Noisy. |

## What it costs your box

Almost nothing in CPU and memory. The add-on moves bytes between the site and
PageCrawl; it does not open a browser, run JavaScript or parse pages, which is the
expensive part and stays on PageCrawl's side.

| Resource | What to expect |
|---|---|
| Memory | About 15 MB idle. Each check in flight adds tens of kilobytes of buffer, so it stays well under 40 MB even when busy. |
| CPU | Idle between checks, and a fraction of one core while carrying them. Measured at 0% idle on an ARM machine. |
| Disk | About 10 MB for the program. It stores no page content and keeps no database. |

That is comfortable on a Raspberry Pi, a Home Assistant Green or Yellow, or any NAS.
It is the connection that matters, not the hardware.

## Bandwidth

This is the part worth sizing, and it depends entirely on how many pages you check
and how often. Every relayed page is downloaded from the site by your box and then
sent on to PageCrawl, so it uses **both** your download and your upload allowance,
roughly the page's weight in each direction.

A rough guide, taking a standard page at 2 MB (a plain text page is nearer 0.5 MB,
an image-heavy retail page 5 MB or more):

| Monitors on this machine | Every hour | Every 6 hours | Once a day |
|---|---|---|---|
| 1 | ~3 GB/month | ~500 MB/month | ~120 MB/month |
| 5 | ~14 GB/month | ~2.4 GB/month | ~600 MB/month |
| 20 | ~58 GB/month | ~10 GB/month | ~2.4 GB/month |

The arithmetic is `monitors x checks per month x page size x 2`.

### What the same traffic would cost as paid bandwidth

This is the number that makes a relay worth running. PageCrawl also sells metered
residential bandwidth at $10 per gigabyte on the Ultimate and Enterprise plans, and
the same pages carried that way are billed by the gigabyte:

| Monitors, checked hourly | Through this machine | As paid residential bandwidth |
|---|---|---|
| 1 | your own connection | about $14/month |
| 5 | your own connection | about $72/month |
| 20 | your own connection | about $288/month |

To price your own pages rather than this example, use the calculator at
[pagecrawl.io/residential-proxies](https://pagecrawl.io/residential-proxies#cost-calculator);
it takes your page size, check frequency and number of monitors.

Metered bandwidth still wins when you need a page checked from a country you are not
in, or you would rather your own address stayed out of it. A relay wins when the page
simply needs to see an ordinary connection and you already have a machine that is on.

Note the upload column of your own plan. Home connections often have a tenth of the
download speed on upload, and a check that takes seconds to fetch can take longer to
hand back.

Two things keep this in hand:

- Set a monthly limit per machine in PageCrawl under Settings → Relays. Once it is
  reached, checks go back to PageCrawl's proxies on their own rather than failing.
- Relay only the monitors that need it. A monitor whose page works fine from
  PageCrawl's own addresses gains nothing from being relayed and costs you the
  bandwidth.

If your Home Assistant box is on a metered or capped connection, set that limit
before you start.

## Troubleshooting

Everything below falls back to PageCrawl's proxies rather than failing a check, so
the symptom is usually "it worked but used the wrong address" rather than an error.

| Symptom | What to do |
|---|---|
| Add-on stops immediately | No token set. Check the Configuration tab; the log says so. |
| Log says the gateway rejected the machine | The machine was removed or the token revoked in PageCrawl. Add it again. |
| Shows Offline in PageCrawl | The add-on is not running, or this box has no outbound internet. The log's self-check will say which. |
| Connected, but checks do not use it | The monitor's Location is not set to this machine. |
| Some page content missing | If you run Pi-hole or AdGuard, ad and tracker domains do not resolve here, so relayed pages can render slightly differently. Harmless. |
