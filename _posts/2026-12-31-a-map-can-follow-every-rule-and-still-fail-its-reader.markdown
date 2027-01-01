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

Now every print map with streams gets checked for that, and the report lists any name sitting on one.

## A matching set of maps can still be wrong

Software teams use a design system, a shared set of buttons and colors, so nobody has to invent a new button for every screen. I want one for maps, too. If I make a paddling guide, the launch symbol on page 40 should mean what it meant on page 4.

But a skinny river valley and a round lake need different pages, even in the same guide. [One study of well-made maps](https://doi.org/10.1111/tgis.70329) found that the layouts that scored best on its design measures depended heavily on the shape of the area. And a map can match all its neighbors and still not help the person holding it.

AI tools do seem to lean toward sameness. [Design Creativity Bench](https://arxiv.org/abs/2610.11539), a preprint, gave AI models and human designers written briefs for app and website screens. (The authors work for Kombai, which makes AI design products, so keep that in mind.) The best model followed the briefs slightly better than the humans did. But when the researchers compared designs for the same kind of screen in different lines of business, the human designs varied more, by about half again on their score. That score doesn't say whether anybody could use the screens. [Other](https://arxiv.org/abs/2609.38183) [studies](https://doi.org/10.1080/0144929X.2026.2726451) have also found AI-assisted work drifting toward sameness.

## I want the brief to turn on the right checks

Ready-made parts help an agent follow the rules. When [Cha and colleagues](https://doi.org/10.1145/3772363.3798616) compared three ways of getting AI agents to stick to a design system, prebuilt components scored highest for compliance. Maps have parts like that, too, like the campsite icon. The campsite icon doesn't know this map is about streams, so somebody has to write that down.

Here's how much of that exists for my trail map.

| Part of the brief | For the trail map | Does it exist? |
|---|---|---|
| Reader | Walk leaders | Yes, it's in the brief |
| Task | See where each bend sits relative to the nearest stream | Yes, it's in the brief |
| What to protect | The streams near those bends | No. I tick a box to move labels off streams, for the whole map |
| Automatic check | Flag any label that covers a stream | Yes, on every print map with streams. It treats every stream the same |
| AI critic | Say what gets in the reader's way | Yes, in the experiment |
| Test with a person | Ask someone to point to the stream nearest a given bend | Not yet |
{: style="overflow-wrap: break-word"}

Row three is the part I'm missing. If the brief says the readers need the streams near the bends, the labels should move off those streams without me ticking anything. I'd also like it to give me the question to ask a real reader later.

Encoding conventions has a catch, though. Every check is one more rule all the maps have to share, and [a review of studies](https://doi.org/10.1080/0144929X.2026.2726451) on creating with AI found that ideas drifted closer together when the task was more tightly constrained. The more I write down, the more alike my maps could get.

So I'm planning a design agent that offers up to three designs for the same place, all held to the same checks. For a river guide, one might lead with the landforms. Another might be all about where you can get out and find a sandwich. I'd pick the one that suits the trip.

## I trust AI a lot, but it can't move the river

I trust AI a lot, and that's why I am going to be pushing it as far as it can go to make better maps. I'm excited to see how far I can get with design.

Geography is where I draw the line. Agents can't touch the source coordinates or the names. Ordinary code draws those. ([CartoAgent](https://doi.org/10.1080/13658816.2025.2507844), a research project, also keeps map styling separate from the geographic data.) They can suggest the layout and the colors, or which label wins when there isn't room for both.

Every map changes how a river looks, of course. The projection bends it, and simplifying the line irons out some of the wiggles. Those choices, along with the scale and the area shown, go in a draft I approve before anything gets drawn. If an agent wants to change one, it has to ask me.

Some of this is still a plan. Today the regular jobs follow rules I can read, and the agents work in a separate experiment. A print job can reuse an agent's saved answers, but only if I approve it.

## The next test is a person

An AI critic can tell me a label is in the way. It can't tell me whether you'd find the stream.

Researchers tested that kind of thing with hazard maps, in a preprint called [Agentic Hazard Mapper](https://arxiv.org/abs/2610.32738). Two dozen people did a set of tasks, like planning a way out, with maps made by AI agents and with the local city's official ones. They scored higher and finished sooner with the AI-made maps, and said it took less effort. It was a small group of young adults, so please don't run an evacuation on it. A caption also says the AI-made map it shows had its layout adjusted afterward to match the official one, so the AI didn't do all of the layout by itself.

My trail map hasn't had that test. Somebody other than me needs to sit down with it and find the stream closest to the third bend, while I keep my mouth shut and watch where they get stuck.

Rules are made to be broken, but I'm not sure I've made a conscious decision lately to break any cartography rules. Have you? Tell me about it [on Bluesky](https://bsky.app/profile/ivanstorck.com), or [open an issue on GitHub](https://github.com/ivanoats/ChartChandler/issues) if it's something ChartChandler should know.

## References

Boussioux, L., Zhao, Z., & Cho, K. (2026). One Tool, One Taste? How Vibe Coding Trades Collective Diversity for Individual Creativity. arXiv:2609.38183 (preprint). <https://arxiv.org/abs/2609.38183>

Cha, S., Jo, S., Shin, J., & Seo, K. (2026). Design System-Compliant User Interface Generation with LLM Agents: A Comparative Study of Context Engineering Strategies. CHI 2026 Extended Abstracts, article 206. <https://doi.org/10.1145/3772363.3798616>

de Rooij, A., & Biskjaer, M. M. (2026). Does generative AI make us think alike? A systematic review and meta-analysis of homogenisation effects in human–AI co-creation. Behaviour & Information Technology. Advance online publication. <https://doi.org/10.1080/0144929X.2026.2726451>

Rusia, A., Bhole, A., Gupta, P., & Dey, D. (2026). Design Creativity Bench: Measuring creativity in LLM-Generated UI. arXiv:2610.11539 (preprint). <https://arxiv.org/abs/2610.11539>

Wang, C., Kang, Y., Gong, Z., Zhao, P., Feng, Y., Zhang, W., & Li, G. (2025). CartoAgent: a multimodal large language model-powered multi-agent cartographic framework for map style transfer and evaluation. International Journal of Geographical Information Science, 39, 1904-1937. <https://doi.org/10.1080/13658816.2025.2507844>

Wu, S., Lin, L., Chen, Y., Yokokubo, A., & Hurni, L. (2026). Agentic Hazard Mapper: Emulating Expert Map-Making with AI Agents for Risk Communication. arXiv:2610.32738 (preprint). <https://arxiv.org/abs/2610.32738>

Yang, N., Wu, F., Wei, Z., & Wang, Y. (2026). Learning From Good Maps: A Dataset and Analysis of Layout Patterns. Transactions in GIS, 30(4), e70329. <https://doi.org/10.1111/tgis.70329>
