---
layout: single
title: "A map can follow every rule and still fail its reader"
date: '2026-12-31 12:00:00'
excerpt: "ChartChandler made a trail map that passed every check and hid the streams its brief asked for. Here's how I plan to write a map's purpose down where a check can find it."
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

ChartChandler made me a trail map that passed every check I had, and it was still a bad map. The labels were sitting on top of the streams, and the streams were the whole reason for the map.

[ChartChandler](/meet-chartchandler/) is my experiment in building a map factory the way people build software factories. I started it to hand off the repetitive parts of my cartography consulting. I work solo, so its checks stand in for the coworker who would normally look over my shoulder. This time the coworker said "looks great!" and went to lunch.

## The map passed its checks and hid the streams

The place on this map is made up, and so are its readers. I told ChartChandler the map was for people who lead group walks, and that they needed to see where each bend in the trail sits relative to the nearest stream.

The first version piled the stop names on top of each other. An AI agent picked a fix, and the next version passed all the automatic checks. Then a second AI looked at the page. All it had to go on was who the map was for and what they were trying to do, and it said the labels were covering up the streams. THE STREAMS. The thing the map was for!

Well, of course it passed. My checks looked for labels bumping into other labels, and nothing in them said that water mattered. There's a check for that now (you have to turn it on), and in the version after that, every label moved off the water. The critic still had complaints. Critics do.

It was one trial on an imaginary trail, so don't read too much into it. But how do I keep a map factory from acing its own tests and missing the point of the map?

## A matching set of maps can still be wrong

If you've worked on a software team, you've probably used a design system. It's the shared box of buttons and colors that keeps everybody from inventing a new button for every screen. I want one for maps, too. If I make a paddling guide, the launch symbol on page 40 had better mean what it meant on page 4.

But a skinny river valley and a round lake shouldn't get the same page layout just because they're in the same book. In [one study of well-made maps](https://doi.org/10.1111/tgis.70329), which layouts scored best depended a lot on the shape of the area being mapped. And none of that helps if the person holding the map can't do what they came to do. You can follow a design system perfectly and get people lost, beautifully.

I worry about this more when AI is doing the designing. [Design Creativity Bench](https://arxiv.org/abs/2610.11539) is a preprint by people who work for Kombai, which makes AI design products, so add salt to taste. They compared AI models with human designers on written briefs for app and website screens. The best model met nearly everything the briefs asked for, a hair better than the humans did. Then they looked at pairs of designs for the same kind of screen in different lines of business. The two human designs in a pair were a lot less alike, by about half again on the paper's score.

That only measures variety. It doesn't tell you whether anybody could use the screens. Still, [other](https://arxiv.org/abs/2609.38183) [studies](https://doi.org/10.1080/0144929X.2026.2726451) have found AI-assisted work getting samey, too. Doing what the brief says and noticing that this brief is different from the last one look like separate skills to me, and I need the factory to have both.

## I want the brief to turn on the right checks

Ready-made parts do help an agent follow the rules. [Cha and colleagues](https://doi.org/10.1145/3772363.3798616) tried three ways of getting AI agents to stick to a design system, and prebuilt components scored highest for compliance. Maps have ready-made parts, too. But the campsite icon has no idea that this map is about streams. Somebody has to write that down where a check can find it.

Here's how much of that exists for my trail map.

| Part of the brief | For the trail map | Does it exist? |
|---|---|---|
| Reader | Walk leaders | Yes, it's in the brief |
| Task | See where each bend sits relative to the nearest stream | Yes, it's in the brief |
| What to protect | The streams near those bends | No. I turn on stream checking by hand, for the whole map |
| Automatic check | Flag any label that covers a stream | Yes, in the experiment. It treats every stream the same |
| AI critic | Say what gets in the reader's way | Yes, in the experiment |
| Test with a person | Ask someone to point to the stream nearest a given bend | Not yet |
{: style="overflow-wrap: break-word"}

See the hole in row three? Right now the stream check only runs if I remember to ask for it. I'd like "walk leaders need the streams near the bends" to turn it on for me, and then hand me the question to ask a real reader later.

The trouble is that every check I add is one more rule all my maps have to obey. [A review of studies](https://doi.org/10.1080/0144929X.2026.2726451) on creating with AI found that ideas drifted closer together when the task was more tightly constrained. So I could fix my stream problem and end up with a shelf full of maps that all look alike. Oof.

## The agent doesn't get to move the river

If I want agents to come up with different designs, I have to be clear about what they're allowed to change. My short version is that the agent never gets to move the river.

Any cartographer will tell you that every map moves the river a little. The projection bends it, and simplifying the line irons out some of the wiggles. So here's the longer version. Agents can't touch the source coordinates or the names. Ordinary code draws those. ([CartoAgent](https://doi.org/10.1080/13658816.2025.2507844), a research project, also keeps map styling separate from the geographic data.) Agents can suggest how it all looks, like the page layout and the colors, or which label wins when there isn't room for both. The projection, the scale, the area shown and how much the lines get simplified all go in a draft that I approve before anything gets drawn. If an agent wants to change one of those, it has to come back and ask me.

Some of this is still a plan. Today the regular jobs follow rules I can read, and the agents work in a separate experiment. A print job can reuse an agent's saved answers, but only if I approve it. What I want to add is a design agent that gives me up to three different designs for the same place, all held to the same checks. For a river guide, one might lead with the route and another with the landforms. Maybe the third is all about where you can get out and find a sandwich. Then I pick the one that suits the trip, and with any luck my maps don't all come out looking like cousins.

## Somebody has to try to use the map

The AI critic caught my stream problem, and I'm glad it did. It can't tell me whether a person would find the right stream.

The researchers behind a preprint called [Agentic Hazard Mapper](https://arxiv.org/abs/2610.32738) went and asked people. They gave two dozen of them hazard maps made by AI agents and hazard maps published by the local city, with a set of tasks to do on each, like planning a way out. People did better with the AI-made maps. They were faster, too, and said it took less effort. It was a small group of young adults, though, so please don't run an evacuation on it. And a caption in the paper says the AI-made map it shows had its layout adjusted afterward to match the official one, so the AI didn't do all of the layout by itself. I like the study anyway, because it measured what people could do with the map.

My trail map hasn't had that test. I need somebody who isn't me to sit down with it and find the stream closest to the third bend, while I keep my mouth shut and watch where they get stuck. Wherever that is, that's probably my next check.

If you make maps or look after a design system, I'd love to hear about a rule you broke because it was getting in your reader's way. I'm [on Bluesky](https://bsky.app/profile/ivanstorck.com). If you have ideas for ChartChandler itself, [open an issue on GitHub](https://github.com/ivanoats/ChartChandler/issues).

## References

Boussioux, L., Zhao, Z., & Cho, K. (2026). One Tool, One Taste? How Vibe Coding Trades Collective Diversity for Individual Creativity. arXiv:2609.38183 (preprint). <https://arxiv.org/abs/2609.38183>

Cha, S., Jo, S., Shin, J., & Seo, K. (2026). Design System-Compliant User Interface Generation with LLM Agents: A Comparative Study of Context Engineering Strategies. CHI 2026 Extended Abstracts, article 206. <https://doi.org/10.1145/3772363.3798616>

de Rooij, A., & Biskjaer, M. M. (2026). Does generative AI make us think alike? A systematic review and meta-analysis of homogenisation effects in human–AI co-creation. Behaviour & Information Technology. Advance online publication. <https://doi.org/10.1080/0144929X.2026.2726451>

Rusia, A., Bhole, A., Gupta, P., & Dey, D. (2026). Design Creativity Bench: Measuring creativity in LLM-Generated UI. arXiv:2610.11539 (preprint). <https://arxiv.org/abs/2610.11539>

Wang, C., Kang, Y., Gong, Z., Zhao, P., Feng, Y., Zhang, W., & Li, G. (2025). CartoAgent: a multimodal large language model-powered multi-agent cartographic framework for map style transfer and evaluation. International Journal of Geographical Information Science, 39, 1904-1937. <https://doi.org/10.1080/13658816.2025.2507844>

Wu, S., Lin, L., Chen, Y., Yokokubo, A., & Hurni, L. (2026). Agentic Hazard Mapper: Emulating Expert Map-Making with AI Agents for Risk Communication. arXiv:2610.32738 (preprint). <https://arxiv.org/abs/2610.32738>

Yang, N., Wu, F., Wei, Z., & Wang, Y. (2026). Learning From Good Maps: A Dataset and Analysis of Layout Patterns. Transactions in GIS, 30(4), e70329. <https://doi.org/10.1111/tgis.70329>
