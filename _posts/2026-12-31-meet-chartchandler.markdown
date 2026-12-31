---
layout: single
title: "Meet ChartChandler, a mapmaker that checks its own work"
date: '2026-12-31 09:00:00'
excerpt: "I wondered where the idea of a map factory would take me. It led to ChartChandler, open-source software that plans a map around its reader, draws it and checks the labels."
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

A software factory is a collection of AI agents that coordinate with each other to build software. I started [ChartChandler](https://chartchandler.netlify.app/) wondering where the idea of a map factory would take me instead.

I'm gearing up my [cartography consulting business](https://chartchandler.netlify.app/services/), and I wanted to see how I could automate certain repetitive jobs without taking the creativity and design out of mapmaking. It's also a solo practice, so nobody at the next desk is going to tell me my labels are a mess. Heuristics for good cartography can act as a reviewer and keep me honest.

None of this replaces a great community of cartographers. I'm lucky to have [CUGOS](https://cugos.org/) here in Seattle as my brain trust.

## It makes the map, then checks it

ChartChandler is open-source software that makes maps for paper and the web. You tell it who the map is for and what they need to find. It proposes a layout, draws the map after you approve it, then checks the finished file for mistakes. AI coding agents helped me write it, but none are at work when it makes a map. It follows rules, and it runs on your own computer.

Labels are a good example of a repetitive job. Here's its first try at naming the stops on a trail.

<figure>
  <img src="/assets/images/chartchandler/labels-before.webp" width="1422" height="520" loading="lazy" decoding="async" alt="Map detail of a red trail where the labels Aspen Terrace, Quarry Steps and Copper Ford are piled on top of each other. Only Copper Ford can be read in full.">
  <figcaption>First try. Copper Vale is a fictional place, so nobody got lost.</figcaption>
</figure>

Three names wanted the same patch of paper. If you've ever labeled a map, you know this fight.

ChartChandler opens the finished PDF and measures whether any label overlaps another one, covers a stop or runs off the edge of the map. This map failed, so it tried other spots close to each stop. That failed too. On the third try it was allowed to move the names farther away and draw little lines back to the dots.

<figure>
  <img src="/assets/images/chartchandler/labels-after.webp" width="1422" height="520" loading="lazy" decoding="async" alt="The same map detail with every label readable. Aspen Terrace sits above the trail, and Quarry Steps and Copper Ford sit below it, each joined to its stop by a thin line.">
  <figcaption>Third try. Same trail, and now you can read it.</figcaption>
</figure>

If the names still overlap after that, it stops and tells you which ones.

That's the part I'm happy to hand off. Software can measure whether two words overlap, but a person still has to look at the map and decide if it's any good. (Look at Copper Ford. Its line crosses a road and its label sits on the river. The checker is fine with that. Are you?)

## It starts with what the reader needs to find

One of the examples is for a sketch club. The members want to know where a trail leaves the trees near a stream. They share photocopies, so color is no help, and they need large type.

Give ChartChandler that brief with a limit of two pages, and it suggests two overlapping sheets with bigger labels and a style that survives a photocopier. With a limit of one page it still fits the whole trail, but everything gets smaller. You decide which one suits the club before anything gets drawn.

## Try the sketch club's map

You'll need git and [uv](https://docs.astral.sh/uv/). These commands make the two-page plan.

```bash
git clone https://github.com/ivanoats/ChartChandler.git
cd ChartChandler
mkdir -p runs
uv run --project services/factory --frozen chart-chandler \
  propose examples/intake/workshop.json --html runs/two-pages.html
```

Now change the limit to one page and make another plan.

```bash
sed 's/"page_budget": 2/"page_budget": 1/' \
  examples/intake/workshop.json > runs/one-page.json
uv run --project services/factory --frozen chart-chandler \
  propose runs/one-page.json --html runs/one-page.html
```

Open `runs/two-pages.html` and `runs/one-page.html` in your browser and compare them. Which one would you hand to the club?

Those are plans. Drawing the finished maps takes more setup, and for now part of it needs a Mac. The [README](https://github.com/ivanoats/ChartChandler#readme) has the details.

## It only knows made-up places so far

Every map it has drawn is of somewhere fictional. I can break an imaginary valley all day without sending a real hiker into a real creek. Real open data comes later, after I've reviewed the pretend maps properly.

So this is an experiment. Please don't navigate with it.

<figure>
  <img src="/assets/images/chartchandler/copper-vale-sheet-1.webp" width="1000" height="1648" loading="lazy" decoding="async" alt="Full print sheet titled Copper Vale, sheet 1 of 2. A red trail with five labeled stops crosses a valley with streams, woodland, contour lines and two roads. A scale bar and legend sit below the map.">
  <figcaption>The whole sheet, one of two. Made for a 6 by 9 inch page.</figcaption>
</figure>

The main code is open source under the Apache 2.0 license. There's an optional piece that draws with QGIS, and that one is GPLv3.

## Help me see where this goes

Right now ChartChandler can plan a map around its reader and catch its own label collisions, in places that don't exist. I hope it helps me make maps, and I hope it becomes an important tool that others in the GIS community adopt and improve.

What map do you need? [Open an issue on GitHub](https://github.com/ivanoats/ChartChandler/issues) and tell me who would read it and what they'd be trying to find. If you make maps for a living and my labels make you wince, I especially want to hear from you.
