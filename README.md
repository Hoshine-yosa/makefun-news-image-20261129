# The World in One Day — 29 November 2026

[![news-image-20261129](https://make.fun/badge/news-image-20261129.svg)](https://make.fun/bounty/news-image-20261129)
[![rank](https://make.fun/badge/news-image-20261129/Hoshine-yosa/makefun-news-image-20261129/rank.svg)](https://make.fun/bounty/news-image-20261129)
[![reward](https://make.fun/badge/news-image-20261129/Hoshine-yosa/makefun-news-image-20261129/reward.svg)](https://make.fun/bounty/news-image-20261129)

One image summing up the world's news of **Sunday 29 November 2026**.

Lead story: **Spain votes** in a snap general election — polls 09:00–20:00 CET,
38.7m voters, 350 seats, 176 for a majority. Final polls put the PP on 31%,
the PSOE on 29% and Vox on 18%; a PP–Vox majority would put the far right in
national government for the first time since Franco.

Also on the page: Myanmar airstrikes hit a wedding (30+ killed), a school blast
in Afghanistan kills 10, Taiwan's KMT wins local elections and the nuclear
referendum passes, Ukraine's drone war, a cyberattack on Britain's pensions
department, a M5.0 quake off Los Angeles, Victoria's conservatives ending
12 years of Labor, and Macy's 100th Thanksgiving Parade.

## How it is built

`poster.html` is a hand-written 1024×1024 newspaper page (HTML + CSS + inline
SVG, system fonts only, no network). `shoot.sh` renders it to `entry.png` with
a headless Chromium screenshot — the same HTML always renders the same PNG
bytes. `main.ts` is the entry program: it copies `entry.png` to
`/output/entry.png` and checks the size (≤ 1 MiB) and the PNG magic bytes.

Run it locally:

```sh
./shoot.sh            # renders entry.png
MAKEFUN_OUTPUT_DIR=out node main.ts   # copies it to out/entry.png
```

## Sources

Reuters, AP, AFP, Al Jazeera, Nikkei, The Straits Times — every story
cross-checked across at least two outlets.
