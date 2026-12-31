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

A design system can keep a software team from inventing a new button every time it builds a screen. It can't tell them whether the screen makes any sense. Maps have the same problem. You can give every map matching symbols and tasteful colors and still end up with one that gets people lost, beautifully.

I found that out while building [ChartChandler](/meet-chartchandler/), my experiment in turning a software factory into a map factory. It made a map that passed every check I had and hid the one thing the brief said its readers needed.

## The map passed its checks and hid the streams

I gave an experimental version of ChartChandler a brief for a fictional trail map. I made up the readers as well. They were walk leaders who needed to see where each bend in the trail sits relative to the nearest stream.

The first try piled the stop names on top of each other. One AI agent picked a fix, and the new map passed every automatic check. Then a second AI looked at it. It got only the page, the audience and what they needed to do. It pointed out that the labels were covering up the streams. The streams! The thing the map was for!

My checks had measured whether labels hit other labels. Nobody had told them the streams mattered. So now there's an optional check for that, and the next version moved every label off the water. (The critic still had complaints. Critics do.)

That's one trial in a place that doesn't exist, so it doesn't prove much. It left me with a good question, though. How do you stop a map factory from passing all its own checks while it defeats the point of the map?

## Matching maps are fine until the job changes

It helps to pull apart three things that get lumped together as good design.

- **Consistency** means shared habits that help the reader. In a paddling guide, the launch symbol on page 40 should mean what it meant on page 4.
- **Variation** means different situations get different designs. A skinny river valley and a round lake need different pages. [One study of well-made maps](https://doi.org/10.1111/tgis.70329) found that the layouts that scored best on its design measures depended heavily on the shape of the area.
- **Fitness for purpose** means the reader can do what they came to do.

A system can be great at the first one and never notice it has missed the last one. Sameness only bothers me when the job calls for something different and the system doesn't adapt.

AI tools do seem to lean toward sameness. A preprint called [Design Creativity Bench](https://arxiv.org/abs/2610.11539) gave AI models written briefs for app and website screens. (The authors work for Kombai, which makes AI design products, so keep that in mind.) Every model met more than nine in ten of the listed requirements, and on that measure the best model edged out the human designers. The researchers also took pairs of briefs for the same kind of screen in different lines of business and scored how different the two designs came out. The human pairs scored about half again as high as the AI pairs.

That score measures variety. It doesn't say whose designs were better, or whether anybody could use them. [Other](https://arxiv.org/abs/2609.38183) [studies](https://doi.org/10.1080/0144929X.2026.2726451) have also found AI-assisted work drifting toward sameness. For a map factory, I take that as a warning that following the brief and adapting to it are separate skills.

## Intent has to be written where a check can find it

Ready-made parts help an agent follow the rules. When [Cha and colleagues](https://doi.org/10.1145/3772363.3798616) compared three ways of getting AI agents to stick to a design system, assembling prebuilt components scored highest for compliance. Mapmakers have parts like that too, like the campsite icon and the blue for water. But a box of parts doesn't know that this map is about streams.

So what would it look like to write that down? Here's my trail map again, with what exists today and what I still need to build.

| Part of the brief | For the trail map | Does it exist? |
|---|---|---|
| Reader | Walk leaders | Yes, it's in the brief |
| Task | See where each bend sits relative to the nearest stream | Yes, it's in the brief |
| What to protect | The streams near those bends | Proposed. Today a person switches on stream checking for the whole map |
| Automatic check | Flag any label that covers a stream | Yes, in the experiment. It treats every stream the same |
| AI critic | Look at the page and the task, and say what gets in the way | Yes, in the experiment |
| Test with a person | Ask a reader to point to the stream nearest a given bend | Not yet |
{: style="overflow-wrap: break-word"}

The third row is the missing link. I want "walk leaders need the streams near the bends" to turn on the right check by itself, and to give me the question to ask a real reader at the end.

There's a catch. Every new check is one more rule that all the maps have to share. [A review of studies](https://doi.org/10.1080/0144929X.2026.2726451) on creating with AI found that the drift toward similar ideas was stronger when the task was more tightly constrained. So the more intent I write down for a machine, the more alike my maps could get. I need something pushing the other way.

## The river's coordinates stay put, and its looks can change

I like to say the agent never gets to move the river. That needs some explaining, because every map changes how a river looks. The projection bends it, the scale shrinks it, and simplifying the line irons out some of the wiggles.

So here's where I'm drawing the boundaries. The source coordinates and the names are off limits to the agents. Ordinary code draws them. ([CartoAgent](https://doi.org/10.1080/13658816.2025.2507844), a research project, also keeps its style agents away from the geographic data.) Agents can propose how the map looks, including the page layout, the colors, the lettering and which labels win when space runs out. The projection, the scale, the area shown and any simplifying belong in the draft I approve before anything gets drawn. Changing one of those means asking me again.

Part of that is still a plan. Today ChartChandler's regular jobs follow rules I can read. AI agents do their thinking in a separate experiment, and a print job can reuse their saved answers if I approve it. The design agent I have planned is my push against sameness. It would offer up to three different designs for the same place, all held to the same checks. For a river guide, one might put the route up front while another leads with the landforms. A third might be all about where you can get out and find a sandwich. I'd pick the one that suits the trip.

## The real test is what a reader can do

An AI critic caught my stream problem, and I'm glad it did. It still can't tell me whether a real person would find the right stream.

For a preprint called [Agentic Hazard Mapper](https://arxiv.org/abs/2610.32738), researchers gave two dozen people two kinds of hazard map, one made by AI agents and one published by the local city. People did a set of tasks with each, including planning a way out. Compared with the official maps, they scored higher on the tasks with the AI-made ones, finished sooner and said it took less effort. A caption in the paper says the AI-made map it shows had its layout adjusted afterward to match the official one, so the AI didn't do all of the layout by itself. It was a small group of young adults, so I wouldn't stretch the result very far. (Please don't run an evacuation on it.) But that's the kind of evidence I want, because it measures what people could do with the map.

My trail map hasn't had that test. Somebody other than me would need to sit down with it and find the stream closest to the third bend, while I keep my mouth shut and watch where they get stuck.

Do you make maps, or look after a design system? Tell me about a rule you broke because it was getting in your reader's way. I'm [on Bluesky](https://bsky.app/profile/ivanstorck.com), or you can [open an issue on GitHub](https://github.com/ivanoats/ChartChandler/issues).

## References

Boussioux, L., Zhao, Z., & Cho, K. (2026). One Tool, One Taste? How Vibe Coding Trades Collective Diversity for Individual Creativity. arXiv:2609.38183 (preprint). <https://arxiv.org/abs/2609.38183>

Cha, S., Jo, S., Shin, J., & Seo, K. (2026). Design System-Compliant User Interface Generation with LLM Agents: A Comparative Study of Context Engineering Strategies. CHI 2026 Extended Abstracts, article 206. <https://doi.org/10.1145/3772363.3798616>

de Rooij, A., & Biskjaer, M. M. (2026). Does generative AI make us think alike? A systematic review and meta-analysis of homogenisation effects in human–AI co-creation. Behaviour & Information Technology. Advance online publication. <https://doi.org/10.1080/0144929X.2026.2726451>

Rusia, A., Bhole, A., Gupta, P., & Dey, D. (2026). Design Creativity Bench: Measuring creativity in LLM-Generated UI. arXiv:2610.11539 (preprint). <https://arxiv.org/abs/2610.11539>

Wang, C., Kang, Y., Gong, Z., Zhao, P., Feng, Y., Zhang, W., & Li, G. (2025). CartoAgent: a multimodal large language model-powered multi-agent cartographic framework for map style transfer and evaluation. International Journal of Geographical Information Science, 39, 1904-1937. <https://doi.org/10.1080/13658816.2025.2507844>

Wu, S., Lin, L., Chen, Y., Yokokubo, A., & Hurni, L. (2026). Agentic Hazard Mapper: Emulating Expert Map-Making with AI Agents for Risk Communication. arXiv:2610.32738 (preprint). <https://arxiv.org/abs/2610.32738>

Yang, N., Wu, F., Wei, Z., & Wang, Y. (2026). Learning From Good Maps: A Dataset and Analysis of Layout Patterns. Transactions in GIS, 30(4), e70329. <https://doi.org/10.1111/tgis.70329>
