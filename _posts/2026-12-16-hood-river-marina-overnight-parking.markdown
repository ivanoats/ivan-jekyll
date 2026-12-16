---
layout: single
title: "Can I leave my car at Hood River Marina overnight?"
date: '2026-12-16 09:00:00'
excerpt: "I rebuilt the Northwest Discovery Water Trail map so I could send a link to the person picking me up. How do we keep the parking notes current?"
tags:
- maps
- paddling
- openlayers
- side-projects
---

The Northwest Discovery Water Trail guide says no. I put that bit of information on a [page you can send to the person helping you shuttle your car](https://ndwt-ol-chakra.netlify.app/sites/hood-river-marina/).

I like maps. I particularly like maps with lots of layers I can turn on and off. How much of that do you want to fool around with if you're the person driving the car?

I rebuilt the [Northwest Discovery Water Trail map](https://github.com/ivanoats/ndwt-ol-chakra) so you can poke around on the Columbia and see where you might like to paddle. I can download a GPX waypoint for my GPS and send you the link to the same place. You don't have to install my favorite mapping software to come pick me up.

## Where do you keep the data?

In [a GeoJSON file](https://github.com/ivanoats/ndwt-ol-chakra/blob/main/public/data/ndwt.geojson).

If you haven't used GeoJSON, have a look. Search for Hood River Marina. You'll find the parking restriction in a field called `notes`. There's also a field called `dayUseOnly-src`. I could have just put "Day use only" on the page. Does that apply to my car? How about the boat if I tie up at the guest dock? Somebody went to the trouble of writing down the distinction. I'd like to keep it.

I brought those notes over from the old trail site. I'd check with the Port of Hood River before arranging a shuttle. Putting old information on a new website is a particularly easy way to make it look current.

[Next.js reads the file](https://github.com/ivanoats/ndwt-ol-chakra/blob/main/src/adapters/inbound/next/load-sites.ts) when I build the site. It generates a page for each place and puts the site data in the map page, where [OpenLayers](https://openlayers.org/) draws the points. Netlify serves the resulting files. Your browser still goes out to get the underlying map tiles from whichever provider you've selected.

I can run the whole thing on my laptop. So can the next volunteer who takes an interest in it. If you'd just as soon use QGIS, help yourself to the GeoJSON.

## I made the stylesheet bigger

The repository is called `ndwt-ol-chakra`. The last part of that name is getting less descriptive all the time.

I [took Chakra UI out](https://github.com/ivanoats/ndwt-ol-chakra/pull/34). I'd been sending JavaScript to your phone to figure out what things should look like. With Panda CSS I can do a good deal of that work once, on the computer building the site.

These figures are from my notes on the original comparison. I built the same map both ways and compressed the JavaScript and CSS.

| gzip -9 | Chakra UI | Panda CSS and Ark UI |
| --- | ---: | ---: |
| JavaScript | 371.9 KiB | 294.0 KiB |
| CSS | 1.4 KiB | 9.7 KiB |
| Total | 373.3 KiB | 303.7 KiB |

If I'd only looked at the CSS I'd have put it all back.

## Who gets to fix the map?

I like having a history of changes in Git. I have a harder time explaining why somebody who knows the parking regulations at Hood River Marina ought to learn Git in order to correct me.

I'd like the [Washington Water Trails Association](https://www.wwta.org/) to be able to make a correction once, wherever they keep their records, and have it show up on the map the next time the site builds. That's still work to do. I'd like to find out how well that works on this trail before trying it on the others.

If you help maintain a water trail, how does a change at a boat ramp make its way into your guide? I'd particularly like to hear from whoever gets the phone call.
