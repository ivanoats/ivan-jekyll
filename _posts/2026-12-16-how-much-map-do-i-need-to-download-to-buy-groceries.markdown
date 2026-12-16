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

Here's what I wound up with for the [original experiment](https://github.com/ivanoats/ndwt-ol-chakra/pull/117). I've included the whole trail dataset for comparison.

| Dataset | Places | Bytes of compact JSON | Bytes after gzip -9 |
| --- | ---: | ---: | ---: |
| [Hood River services](https://github.com/ivanoats/ndwt-ol-chakra/blob/5be68f939b5155627e649b87b43738ba3c303850/src/components/hood-river-services.json) | 4 | 1,561 | 631 |
| [Northwest Discovery Water Trail](https://github.com/ivanoats/ndwt-ol-chakra/blob/5be68f939b5155627e649b87b43738ba3c303850/public/data/ndwt.geojson) | 159 | 115,802 | 13,698 |

I ran each file through `JSON.parse` and `JSON.stringify` to take out the extra white space, then compressed it with Node's `gzipSync`. That's just the data. You still have to download the code to draw the map, and the map underneath all those little dots.

In the pilot I put the whole list right in the map. Choose Hood River under Nearby services and you'll find Big Winds and the Hood River Inn along with Safeway and the history museum. The museum is practically next door to the marina.

## When I'd use PMTiles

Now suppose I want to draw all the streets along the Columbia, right down to the street Safeway is on. If you're looking at Hood River, why should you have to download the streets of Lewiston?

That's where I like [PMTiles](https://docs.protomaps.com/pmtiles/). I can put the tiles for the whole area in one file on a web server. The file has a directory in it. The software in your browser looks up where the tiles it wants are in the file and asks the server for just those bytes. If you've ever wondered what the `Range` header in an HTTP request was good for, there you go.

I'd have to make the tiles and keep them up to date. At the moment the trail map gets its background tiles from other people's servers. I think it's a little cheeky to call that "zero infrastructure." Somebody's running the servers.

I'd be interested in comparing the two ways of serving the same map. I'd empty the browser cache first. Then I'd zoom in on the marina and pan over to the store. Then I'd go back to the marina and see how much I had to download all over again. I can measure that. Whether either version would save me any battery life is anybody's guess.

## Why I left Lewiston out the first time

I ran into a problem when I tried this in Lewiston. The trail guide puts the North Lewiston Ramp a few miles up the Clearwater. The coordinates in the [original file](https://github.com/ivanoats/ndwt-ol-chakra/blob/20e475d4ba629995102d67c4b3919cdbd39058ee/public/data/ndwt.geojson) were in whole degrees. Have a look at where [that puts you](https://www.openstreetmap.org/?mlat=46&mlon=-116#map=9/46/-116).

I could give you a very precise distance to the nearest grocery store from there.

## Update, December 16, 2026

I asked you to send me a pin for North Lewiston Ramp. As it turns out, I had two of them.

Here's what somebody had written in the notes for Steelhead Park, in the very same file.

> Also see: North Lewiston Ramp

(I suppose I could have read the notes.)

Does "also see" mean there's another place to put in? The [Army Corps of Engineers' master plan for Lower Granite](https://www.nww.usace.army.mil/Portals/28/181003_revised_LGMP_main.pdf#page=90) cleared that up. North Lewiston Ramp and Clearwater Ramp were both old names for Steelhead Park.

The coordinates for Clearwater Ramp put me right between the docks in the aerial photo. Somebody had already marked the [boat ramp on OpenStreetMap](https://www.openstreetmap.org/node/8304758834), practically on top of that point. I kept the Clearwater Ramp coordinates and the Steelhead Park name. You can still look up either of the old names and wind up at [Steelhead Park](https://ndwt-ol-chakra.netlify.app/sites/steelhead-park/).

Over in Clarkston, I had [Greenbelt Ramp](https://ndwt-ol-chakra.netlify.app/sites/greenbelt-ramp/) out in the Snake River, south of the Blue Bridge. The [Corps directions](https://www.nww.usace.army.mil/Locations/District-Locks-and-Dams/Lower-Granite-Lock-and-Dam/Greenbelt-Ramp/) said to look just north of the bridge. Sure enough, there's the ramp, tucked inside the breakwater.

Open the layers menu on the [water trail map](https://ndwt-ol-chakra.netlify.app/) and try Lewiston under Nearby services. There's a Sinclair convenience store and a Super 8 near the ramp. Switch to Clarkston and you'll find the Asotin County Library and Tomato Bros. (I realize you can save yourself the trouble of buying groceries by ordering a pizza.)

And the groceries? From Greenbelt Ramp it's [about a third of a mile to Albertsons](https://github.com/ivanoats/ndwt-ol-chakra/blob/64a35cff31756484adf52bc8a0943ca8ea1c5ce3/docs/plans/openpois-layer.md#lewiston-and-clarkston-services-december-16-2026), according to the routing software. If you've walked it, [which way would you go](https://github.com/ivanoats/ndwt-ol-chakra/issues/new) with a bag of groceries in each hand?
