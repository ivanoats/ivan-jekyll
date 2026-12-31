---
layout: single
title: "Meet ChartChandler, a mapmaker that checks its own work"
date: '2026-12-31 09:00:00'
excerpt: "ChartChandler is open-source software that plans a map around what the reader needs to find, draws it, then checks the finished file for labels that ran into each other."
header:
  teaser: /assets/images/chartchandler/og.png
  og_image: /assets/images/chartchandler/og.png
  og_image_alt: "Fictional trail map with five labeled stops, some joined to their labels by thin lines."
tags:
- maps
- cartography
- gis
- open-source
---

[ChartChandler](https://chartchandler.netlify.app/) is open-source software I'm building to make maps for paper and the web. You tell it who the map is for and what they need to find. It proposes a layout, draws the map after you approve it, then goes over the finished file looking for mistakes.

It makes mistakes, too. Here's its first try at labeling a trail.

<figure>
  <img src="/assets/images/chartchandler/labels-before.webp" width="1422" height="520" decoding="async" alt="Map detail of a red trail where the labels Aspen Terrace, Quarry Steps and Copper Ford are piled on top of each other. Only Copper Ford can be read in full.">
  <figcaption>First try. Copper Vale is a fictional place, so nobody got lost.</figcaption>
</figure>

Three stops wanted the same patch of paper. If you've ever labeled a map, you know this fight.

## It moves the labels and keeps the bad version

After ChartChandler draws a map, a separate check opens the PDF and measures where the words landed. This one failed, so it tried other spots close to each stop. That failed too. On the third try it was allowed to move the names farther away and draw little lines back to the dots.

<figure>
  <img src="/assets/images/chartchandler/labels-after.webp" width="1422" height="520" loading="lazy" decoding="async" alt="The same map detail with every label readable. Aspen Terrace sits above the trail, and Quarry Steps and Copper Ford sit below it, each joined to its stop by a thin line.">
  <figcaption>Third try. Same trail, and now you can read it.</figcaption>
</figure>

It only gets those two do-overs. If the labels still collide after that, it stops and tells you. It also saves every attempt, so you can see what changed and decide whether you agree.

Passing the checks doesn't make a map good. Software can measure whether two words overlap, but a person still has to look at the thing and say yes. (Look at Copper Ford. Its line crosses a road and its label sits on the river. The checker is fine with that. Are you?)

## I wanted to see where a map factory would take me

You've probably heard people talk about software factories. I started ChartChandler wondering what would happen if I built a map factory instead.

I'm gearing up my cartography consulting business, and some of that work is the same fiddly job over and over. Could I automate those parts and still keep the creativity and design in mapmaking? That's the fun part. I'm not giving it away.

It's also a solo practice, so there's nobody at the next desk to tell me my labels are a mess. Checks built on good cartography principles can review my work and keep me honest.

None of this replaces a great community of cartographers. I'm lucky to have [CUGOS](https://cugos.org/) here in Seattle as my brain trust, and they're much better company than a PDF checker.

## It asks what the reader needs to find

One of the examples is a sketch club that wants to know where a trail leaves the trees near a stream. They'll be sharing photocopies, so color is no help, and they want large type.

Give ChartChandler that brief and a limit of two pages, and it suggests two overlapping sheets with bigger labels and a style that survives a photocopier. Cut the limit to one page and it still fits the whole trail, at a smaller scale with less room for detail. You get to see that tradeoff before anybody draws anything.

There's no AI model picking the layout or drawing the map. It runs on your own computer, and once it's installed it doesn't need the internet.

## Try the sketch club's map

You'll need git and [uv](https://docs.astral.sh/uv/). This makes the proposal, which is a web page you can open and poke at.

```bash
git clone https://github.com/ivanoats/ChartChandler.git
cd ChartChandler
mkdir -p runs
uv run --project services/factory --frozen chart-chandler \
  propose examples/intake/workshop.json --html runs/proposal.html
```

Open `runs/proposal.html` in your browser. Then copy `examples/intake/workshop.json`, change `page_budget` to 1 and run it again with a new output name. What did you lose?

Drawing the finished maps takes more setup, and for now part of it needs a Mac. The [README](https://github.com/ivanoats/ChartChandler#readme) has the details.

## It only knows made-up places so far

Every map it has drawn is of somewhere fictional. I can break an imaginary valley all day without sending a real hiker into a real creek. Real open data comes later, after I've sat down and reviewed the pretend maps properly.

So this is an experiment. Please don't navigate with it.

<figure>
  <img src="/assets/images/chartchandler/copper-vale-sheet-1.webp" width="1000" height="1648" loading="lazy" decoding="async" alt="Full print sheet titled Copper Vale, sheet 1 of 2. A red trail with five labeled stops crosses a valley with streams, woodland, contour lines and two roads. A scale bar and legend sit below the map.">
  <figcaption>The whole sheet, one of two. Made for a 6 by 9 inch page.</figcaption>
</figure>

The main code is free under the Apache 2.0 license. There's an optional piece that draws with QGIS, and that one is GPLv3.

## Help me see where this goes

I hope ChartChandler helps me make better maps. I also hope other people in the GIS community pick it up and improve it.

So what map do you need? Tell me who would read it and what they'd be trying to find. [Open an issue on GitHub](https://github.com/ivanoats/ChartChandler/issues), or [find me here](/work-with-me/) if you'd like to work on one together. If you make maps for a living and my labels make you wince, I especially want to hear from you.
