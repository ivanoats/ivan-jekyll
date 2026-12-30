---
layout: single
title: "I made a boat routing package for JavaScript"
date: '2026-12-30 09:00:00'
excerpt: "It finds a way between two points by water, in the browser or in Node. It knows how tall your mast is, and it can cross shipping lanes at right angles."
tags:
- javascript
- typescript
- maps
- sailing
- open-source
---

Google Maps will happily find you a road that fits your car. Ask it to get a sailboat from Port Ludlow to Port Townsend and it will put the boat on a highway. (Technically possible. You'd need a trailer.)

So I published [@ivanoats/water-routing](https://www.npmjs.com/package/@ivanoats/water-routing), an npm package that finds a way between two points by water. It's written in TypeScript, it runs in the browser and in Node, and it has no dependencies. It's free under the MIT license.

```bash
npm install @ivanoats/water-routing
```

## Why I wrote another one

There are other routing packages out there, and you should look at them too. I wanted one in JavaScript, so the same code could draw a route in a web page or work one out on a server. I also wanted to change how it picks a route, because a boat cares about things a car doesn't.

## It knows how tall your mast is

Tell it how much height your boat needs and which bridges are around. It goes under the ones you fit and finds a way around the ones you don't.

Here's a real one. Going from Port Ludlow to Port Townsend, a shorter boat can cut through the Port Townsend Canal, under a fixed bridge. A taller one has to go around Marrowstone Island, which adds a couple of miles. That beats finding out at the bridge.

## It can cross shipping lanes at right angles

Puget Sound has shipping lanes, and the ships in them are very large and do not stop quickly. If you have to cross a lane, [Rule 10 of the navigation rules](https://www.law.cornell.edu/cfr/text/33/83.10) says to do it as close to a right angle as you practicably can. Give the package your lanes and it can redraw a route to cross that way, when it can find a decent one.

## Try it

You bring the map, as GeoJSON lines of navigable water. This tiny one has a short way with a low bridge and a longer way around.

```js
import { buildMeshGraph, findTrack } from "@ivanoats/water-routing";

const line = (...coordinates) => ({
  type: "Feature",
  properties: {},
  geometry: { type: "LineString", coordinates },
});

const water = buildMeshGraph({
  features: [
    line([0, 0], [0.05, 0], [0.1, 0]), // the short way
    line([0, 0], [0, 0.03], [0.1, 0.03], [0.1, 0]), // the long way
  ],
});

const result = findTrack(water, {
  from: { lon: 0, lat: 0 },
  to: { lon: 0.1, lat: 0 },
  spans: [{ id: "low-bridge", lon: 0.05, lat: 0, clearanceFeet: 40, opens: false }],
  airDraftFeet: 53,
});

console.log(result.status, result.coordinates);
// found, and it took the long way
```

Want to see it on real water? It draws the routes in [Salish Nav Planner](https://salish-nav-planner.netlify.app/), my trip planner for the Salish Sea.

This is version 0.1.0, and it's for planning. Please don't navigate with it. Use current charts and look out the window.

## Tell me what it should do next

What does your boat need that this doesn't do yet? Did it send you somewhere silly? [Open an issue on GitHub](https://github.com/ivanoats/salish-nav-planner/issues) and tell me. Feature requests are very welcome, and so are bug reports with a screenshot of your boat going over a peninsula.
