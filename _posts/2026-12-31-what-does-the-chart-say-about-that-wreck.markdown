---
layout: single
title: "What does the chart say about that wreck?"
date: '2026-12-31 09:00:00'
excerpt: "A call with the people building open-source chartplotters gave me an idea for a small experiment with sailors near Shilshole."
canonical_url: "https://chartiles.com/blog/what-does-the-chart-say-about-that-wreck/"
tags:
- maps
- sailing
- nautical-charts
- open-source
---

*I first published this on the [CharTiles blog](https://chartiles.com/blog/what-does-the-chart-say-about-that-wreck/).*

Dirk Wahrheit needed a few minutes to haul his anchor. By the time he was underway, we could see the sunrise behind him at the helm of his catamaran. It was a beauty. Brandon Keepers joined from his pilothouse. I joined from Seattle, where I sail and make maps of Puget Sound.

We all work on chart software, and I had a question for them. Suppose your chartplotter says one thing about a patch of water and mine says another. How do we work out which of us broke it?

I keep coming back to a wreck off Shilshole Bay. NOAA's record credits a Coast Guard notice from late 2017. The field for depth over the wreck is blank. A nearby rock has a charted depth of zero. If my code fills that blank with a zero, the wreck will appear to have the same recorded depth as the rock. I make CharTiles, so I have a pretty good place to check my work. [Tap the wreck](https://chartiles.com/inspect.html?view=features#18/47.6766/-122.4145) and the card should say “Depth not recorded.”

## Same wreck, same answer. Then we got to the buoys.

Jeremy Collins writes [tile57](https://github.com/beetlebugorg/tile57), the chart engine behind his plotter, [Lookout](https://github.com/beetlebugorg/lookout-marine). In his [symbology lab](https://beetlebug.org/tile57/symbology-app/) you can see what a chart symbol looks like. For a test he can make up a tiny patch of water, leave out one of its depth values, and specify how it should look at a given scale and safety contour. If you're building a cockpit display with a coding agent, that's a test you can hand it.

We tried a comparison with a real patch of Shilshole Bay. We ran the same NOAA file through CharTiles and tile57. Both kept the wreck's depth blank.

The buoys were trickier. NOAA gives each light its own record, and the buoy's record points to the light it carries. CharTiles could follow that reference and tell me which light belonged to buoy 1. In tile57 version 0.4.0, we could read the light's characteristics, but neither the native feature export nor the decoded vector tile gave our test the buoy's reference to that light. Both programs put the light and buoy at the same coordinates. I could have stared at their symbols all afternoon and missed the difference. [Here's the Shilshole test, including exactly what we checked.](https://github.com/ivanoats/chartiles/blob/2b7ebe3564bc54f01b14b2517b0a46e1d6eedb9d/tests/fixtures/README.md#shared-shilshole-verification-case)

## Where did that number come from?

Brandon started [Open Waters](https://openwaters.io/about/) after working at GitHub. His [chart catalogue](https://github.com/openwatersio/chart-catalog) let me trace the Seattle chart back to NOAA and check that we had the same edition. He also raised a question about MapLibre, the software that draws my maps. Which of the things a sailor expects to see can we reliably draw with its styling rules? The buoy test shows why I'd want to inspect the underlying record as well.

Dirk wrote [Charts Provider Simple](https://github.com/dirkwa/signalk-charts-provider-simple) to download charts for a boat running Signal K. He can open them aboard in [Freeboard-SK](https://github.com/SignalK/freeboard-sk). His [Open Data Charts](https://github.com/dirkwa/open-data-charts) include depths from surveys and from models of the seabed. When I tap a depth, I'd like the card to tell me whether somebody measured it there or the number came from a grid.

Sebastian Haas builds [enc-tiler](https://gitlab.com/sebastianhaas/enc-tiler). Alongside the tiles you see on screen, it can save the chart features with their original geometry. That's what his [nav-core](https://gitlab.com/sebastianhaas/nav-core) software needs to check whether a planned route passes close to a rock.

You may already have [OpenCPN](https://opencpn.org/OpenCPN/info/about.html) aboard, perhaps with licensed charts from [o-charts](https://o-charts.org/). Other apps show buoys that volunteers mapped for [OpenSeaMap](https://wiki.openstreetmap.org/wiki/OpenSeaMap). If two of your apps agree about a buoy, they may both have gotten it from the same volunteer.

Sebastian would like us to share more of the work of converting charts. He had national hydrographic offices in mind, particularly the ones considering opening up their data. Imagine being the person at one of those offices who gets an email about a missing buoy. Give them the chart edition and a test they can run, and they can see where the record went missing. Open code lets another chart maker check the answer and use the fix. The chart itself still comes with the publisher's terms.

## Help me test the wreck

We'll share our use cases, look at each other's projects and check in after the New Year. Sebastian offered to survey the existing tools. We left one question open. Do we want to share a chart engine, or would separate engines running the same tests do the job?

For now I'd like to try something with sailors in Puget Sound and British Columbia. We could check the missing wreck depth and the buoy's light because we knew which records to look up. I'd like to see whether you can get me back to a record from what you see on your own screen.

Try this ashore. CharTiles is for inspection and isn't for navigation. [Open the wreck](https://chartiles.com/inspect.html?view=features#18/47.6766/-122.4145) and tap it. Send me the app you used, the exact depth message and what you took it to mean. Include the chart edition if you can find it. If you can't, say so. That map link takes me to the spot, but it doesn't identify the edition you saw.

I'm [on Bluesky](https://bsky.app/profile/ivanstorck.com). A screenshot is welcome, especially if your plotter shows something different over that wreck.
