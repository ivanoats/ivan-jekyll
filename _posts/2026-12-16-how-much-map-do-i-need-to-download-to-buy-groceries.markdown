---
layout: single
title: "How much map do I need to download to buy groceries?"
date: '2026-12-16 09:15:00'
excerpt: "I wanted to try PMTiles. Then I checked how much data it took to put a grocery store and a few other places on the map in Hood River."
tags:
- maps
- paddling
- sustainability
- pmtiles
- overture-maps
---

If I paddle to Hood River and walk to Safeway, how far is it? A little over a mile and a half from the marina, according to the [walking directions I looked up](https://github.com/ivanoats/ndwt-ol-chakra/blob/5be68f939b5155627e649b87b43738ba3c303850/docs/plans/openpois-layer.md). That's an estimate. Of course, it's on the way back that I have to carry the groceries.

I wanted to see how much work it would take to add nearby services to the Northwest Discovery Water Trail map. I was interested in using PMTiles, a way to serve an enormous amount of map data from a single file. I figured I'd better see how much data I had.

## What fits in a file

I downloaded the [Overture Maps Places](https://overturemaps.org/) data for Hood River and the bit of Washington across the Columbia. I went through the results looking for places a paddler might walk to and checked the websites for the places I picked. I left out White Salmon. Drawing a rectangle on a map is a lousy way to decide what's within walking distance.

Here's what I wound up with for the [experiment](https://github.com/ivanoats/ndwt-ol-chakra/pull/117). I've included the whole trail dataset for comparison.

| Dataset | Places | Bytes of compact JSON | Bytes after gzip -9 |
| --- | ---: | ---: | ---: |
| [Hood River services](https://github.com/ivanoats/ndwt-ol-chakra/blob/5be68f939b5155627e649b87b43738ba3c303850/src/components/hood-river-services.json) | 4 | 1,561 | 631 |
| [Northwest Discovery Water Trail](https://github.com/ivanoats/ndwt-ol-chakra/blob/5be68f939b5155627e649b87b43738ba3c303850/public/data/ndwt.geojson) | 159 | 115,802 | 13,698 |

I ran each file through `JSON.parse` and `JSON.stringify` to take out the extra white space, then compressed it with Node's `gzipSync`. That's just the data. You still have to download the code to draw the map, and the map underneath all those little dots.

In the pilot I put the whole list right in the map. Turn on "Nearby services (Hood River)" and you'll find Big Winds and the Hood River Inn along with Safeway and the history museum. The museum is practically next door to the marina.

## When I'd use PMTiles

Now suppose I want to draw all the streets along the Columbia, right down to the street Safeway is on. If you're looking at Hood River, why should you have to download the streets of Lewiston?

That's where I like [PMTiles](https://docs.protomaps.com/pmtiles/). I can put the tiles for the whole area in one file on a web server. The file has a directory in it. The software in your browser looks up where the tiles it wants are in the file and asks the server for just those bytes. If you've ever wondered what the `Range` header in an HTTP request was good for, there you go.

I'd have to make the tiles and keep them up to date. At the moment the trail map gets its background tiles from other people's servers. I think it's a little cheeky to call that "zero infrastructure." Somebody's running the servers.

I'd be interested in comparing the two ways of serving the same map. I'd empty the browser cache first. Then I'd zoom in on the marina and pan over to the store. Then I'd go back to the marina and see how much I had to download all over again. I can measure that. Whether either version would save me any battery life is anybody's guess.

## I left Lewiston out

There's a more immediate problem with my little experiment. The trail guide puts the North Lewiston Ramp a few miles up the Clearwater. The coordinates in the file are in whole degrees. Have a look at where [that puts you](https://www.openstreetmap.org/?mlat=46&mlon=-116#map=9/46/-116).

I could give you a very precise distance to the nearest grocery store from there.

If you know the ramp, would you [send me a pin](https://github.com/ivanoats/ndwt-ol-chakra/issues/new) and tell me how you identified it? I'd like to get the landing in the right place first.
