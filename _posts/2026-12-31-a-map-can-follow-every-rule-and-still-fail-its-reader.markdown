---
layout: single
title: "A map can follow every rule and still fail its reader"
date: '2026-12-31 12:00:00'
excerpt: "I love maps. They're my friends. So I built a map factory to make computer-made ones better, and it hid the streams on a map that was all about streams."
header:
  teaser: /assets/images/chartchandler/og.png
  og_image: /assets/images/chartchandler/og.png
  og_image_alt: "Fictional trail map with five labeled stops, some joined to their labels by thin lines."
tags:
- maps
- cartography
- design-systems
- ai
---

I don't know if a map has ever let me down. I love maps. They're my friends.

I used to draw maps as a kid when I was bored, of fantasy cities and islands. I'd pore over the charts in my dad's summer office, of the water in Penobscot Bay, Maine, imagining the farthest we could go in our tiny sailboat. I love transit maps, beginning with Harry Beck's tube map, the successors of which were daily viewing for me when I was a kid in London. Now I love the charts of Puget Sound, where I explore on my sailboat, paddleboard, and kayaks.

I think where maps become difficult for people is when they are computer generated, without the craft of the cartographer designing them. When we started to only use maps as a way to be directed from point A to point B with GPS, in the car or on the boat, they began to lose some of their mystery. It's actually a big potential problem in nautical charting, if a GPS doesn't show a rock because it's zoomed out too far. So there's the question of the appropriate scale of a map, in addition to design.

## I built a map factory instead of a software factory

I created [ChartChandler](/meet-chartchandler/) to try to make these automated maps better. What can we use from LLMs to encode some of the conventions cartographers have been learning about for hundreds of years, and still leave room for humans to do what they do best?

It uses heuristics (rules) to review the process of map creation, and I'm experimenting with multiple AI agents doing that too. I want it to help humans make better maps, make map-making more accessible, and advance the art of cartography with the best available technology we have.

## It made a map that passed every check and hid the streams

One of those experiments was a trail map of a made-up place. I made up the readers, too. They lead group walks, and they needed to see where each bend in the trail sits relative to the nearest stream.

The map passed every automatic check, with labels sitting on top of the streams. My checks only knew to look for labels hitting other labels. It took a second AI, looking at the page and knowing who it was for, to point out the problem.

I saw this process unfold as the software factory was building the project. The AI agents discovered this problem, seemingly on their own, but I had also pointed the agents to research cartographic principles and current cartography papers.

There's a check for covered streams now, but I have to turn it on myself. I want the brief to do that. If it says the readers need the streams, the stream check should come on.

## More rules could make every map look the same

Encoding conventions has a catch. [A review of studies](https://doi.org/10.1080/0144929X.2026.2726451) on creating with AI found that ideas drifted closer together when the task was more tightly constrained. And in [Design Creativity Bench](https://arxiv.org/abs/2610.11539), a preprint about app and website screens, the best AI model followed the brief slightly better than human designers did, but the humans' designs varied a lot more from one brief to the next. (The authors work for Kombai, which makes AI design products.)

I don't want to be handed the same map over and over. So I'm planning an agent that offers up to three designs for the same place, and I'd pick one.

## I trust AI a lot, but it can't move the river

I trust AI a lot, and that's why I am going to be pushing it as far as it can go to make better maps. I'm excited to see how far I can get with design.

Geography is where I draw the line. Agents can't touch the source coordinates or the names. If one wants a different projection or scale, or wants to change the area shown or simplify a line, it has to ask me.

## The next test is a person

An AI critic can tell me a label is in the way. It can't tell me whether you'd find the stream.

Researchers tested that kind of thing with hazard maps, in a preprint called [Agentic Hazard Mapper](https://arxiv.org/abs/2610.32738). Two dozen people did better on tasks like planning a way out, and did them faster, with maps made by AI agents than with the local city's official ones. It was a small group of young adults. A caption also says the AI-made map it shows had its layout adjusted afterward to match the official one, so the AI didn't do all of the layout by itself. My trail map hasn't been tested on anybody yet.

Rules are made to be broken, but I'm not sure I've made a conscious decision lately to break any cartography rules. Have you? Tell me about it [on Bluesky](https://bsky.app/profile/ivanstorck.com), or [open an issue on GitHub](https://github.com/ivanoats/ChartChandler/issues) if it's something ChartChandler should know.

## References

de Rooij, A., & Biskjaer, M. M. (2026). Does generative AI make us think alike? A systematic review and meta-analysis of homogenisation effects in human–AI co-creation. Behaviour & Information Technology. Advance online publication. <https://doi.org/10.1080/0144929X.2026.2726451>

Rusia, A., Bhole, A., Gupta, P., & Dey, D. (2026). Design Creativity Bench: Measuring creativity in LLM-Generated UI. arXiv:2610.11539 (preprint). <https://arxiv.org/abs/2610.11539>

Wu, S., Lin, L., Chen, Y., Yokokubo, A., & Hurni, L. (2026). Agentic Hazard Mapper: Emulating Expert Map-Making with AI Agents for Risk Communication. arXiv:2610.32738 (preprint). <https://arxiv.org/abs/2610.32738>
