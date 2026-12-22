---
layout: single
title: "How I Used Copilot and Codex for Architecture Work in 2026"
date: '2026-12-09 09:00:00'
excerpt: "This year two AI assistants helped me turn a changed requirement into a question a real person could answer. The most useful moments were when they disagreed."
tags:
- ai
- software-architecture
- github-copilot
- codex
---

GitHub Copilot and OpenAI Codex earned their keep this year by helping me get from "the requirements changed" to a question a real person could actually answer. I could follow a design decision into the code and see where the two disagreed. Then I could walk a much narrower question over to the people who owned it.

The habit I'd change is knowing when to stop. More than once, the most useful next step was a short conversation I could have had *before* I generated a very convincing implementation plan.

## Two assistants that disagree beat one that agrees with you

It usually started the same way. A requirement changed partway through a project (this is software, so of course it did). Instead of asking one assistant what to do, I gave the same question to Copilot and to Codex separately. I wanted each one to form its own view of the existing code before it saw the other's answer. Where does the system already support this change? Which parts of the proposed design depend on an assumption?

The interesting reading was always where they disagreed. In one review, Codex flagged a mistake in Copilot's architecture analysis that would have sent me on another round of investigation. The correction was useful because I could check both claims against the repository, and the repository settled it.

If you sail, you know this feeling. When the chartplotter and the paper chart disagree about where the rocks are, you don't split the difference. You go find the buoy.

The research I found is about self-review. Google DeepMind researchers found that when models are asked to review their own reasoning without any outside feedback, they mostly don't improve, and sometimes they talk themselves out of a right answer ([Huang et al., 2024](https://arxiv.org/abs/2310.01798)). Asking the same assistant "are you sure?" is a bit like asking your dog if it ate the sandwich. The case for a *different* assistant comes from my own experience. That paper didn't test it.

Before you get too excited about two models, though, there's a catch. A team that compared hundreds of language models found that the bigger, more accurate ones tend to make the *same* mistakes, even when they come from different companies. On one benchmark, when two models were both wrong, they picked the same wrong answer more often than not ([Kim et al., 2025](https://arxiv.org/abs/2506.07962)). So I treat disagreement as a flag worth chasing, and agreement as a hypothesis that still has to hold up against the code.

I'd give either tool an instruction like this:

> Show me where the current implementation supports this conclusion. If the design document says something different, point me to both places and leave the discrepancy open.

That last sentence matters. A design document might describe an approved change that engineering hasn't built yet. Or the code might reflect a decision nobody wrote down. I want to see the discrepancy while I can still ask someone who remembers why it exists. An assistant that helpfully "resolves" it for me has just erased the most important clue.

## Ask who will run it before you split it up

In a design workshop, an AI assistant proposed splitting an application into several microservices. The team chose a modular monolith instead. That let us keep the distinct parts of the application separate in the code while still deploying them together.

The proposal was still useful, because it gave us a specific tradeoff to argue about. What would we actually gain by deploying those parts independently? Enough to justify asking someone to monitor and troubleshoot each one? For the team that would be operating the thing, keeping deployment simple won easily.

The industry has been having this argument loudly for a while. In 2023 a Prime Video team wrote about moving its video-quality monitoring from a fan of serverless functions into a single process, and reported cutting that service's costs to a small fraction of what they had been. The internet declared microservices dead. Then Adrian Cockcroft pointed out that the result was, in fact, still a microservice, and called it "a Step Functions-to-microservices story" ([The New Stack, 2023](https://thenewstack.io/amazon-prime-videos-microservices-move-doesnt-lead-to-a-monolith-after-all/)). Everyone fought about the label. The team's own decision was about what the thing cost to run and who had to keep it running. That's the question an AI proposal can't answer for you, because it doesn't carry the pager.

Later, in a review before deployment, people with different specialties caught different problems. Someone looking at how the application reported its health spotted something the person reading the deployment configuration didn't, and the reverse was true too. I'd use an assistant to prepare for that kind of review again. I'd also protect time for those people to sit in a room and compare notes, because the assistant can't do that part.

## A ticket can make a guess look settled

Microsoft 365 Copilot helped me pick the thread back up between meetings. I used it to pull open questions out of discussions and draft follow-ups while I bounced between projects. Handy.

The trouble started when an unanswered question traveled. It began as an open item in meeting notes. Then it showed up in a design document with a plausible answer filled in. Then it landed in Jira. By the time a developer saw it, that plausible answer looked like an agreed business rule. (Acceptance criteria give a guess a surprisingly professional appearance.)

A Microsoft Research team surveyed a few hundred knowledge workers about how they use generative AI at work. People who trusted the AI more reported doing less critical thinking about its output, while people who were confident in their own skills did more ([Lee et al., 2025](https://doi.org/10.1145/3706598.3713778)). It's self-reported survey data, so treat it as a signal. But it matches what I saw. A neatly formatted ticket is exactly the moment people stop asking where the answer came from.

I've seen the reverse happen too. A team changes direction, somebody dutifully updates the architecture decision record, and an older ticket keeps telling a developer to build the previous design. Nobody did anything wrong. The ticket just didn't get the memo.

That's a chore I'd hand to an assistant as a reusable skill. Given an approved decision, find the tickets and documents that still depend on the old one. Then show the owner the conflicting passages side by side so *they* can decide what needs to change.

## Specs and proofs matter more when nobody reads the code

All of this ties into a bigger argument the industry is having right now. Some teams are letting agents run with nobody watching. StrongDM's AI team runs what it calls a software factory with two rules. Humans don't write the code, and humans don't review it. They check the software against test scenarios kept outside the codebase, a bit like the holdout set you'd use to test a machine learning model, and against cloned stand-ins for the services it talks to ([Willison, 2026](https://simonwillison.net/2026/Feb/7/software-factory/)). Simon Willison raised the obvious worry. Tests written by agents only help if the agents don't cheat.

When nobody reads the code, the spec is the thing left to argue about. Martin Kleppmann predicts that AI will bring formal verification (proving code correct with a checker) into the mainstream. Models are getting good at writing proofs, and a proof checker rejects a bad proof no matter how confident the model sounds. His point is that the hard part moves to writing down the right specification ([Kleppmann, 2025](https://martin.kleppmann.com/2025/12/08/ai-formal-verification.html)). That's exactly where my tickets went sideways. A proof that the code matches a made-up business rule is a very rigorous wrong answer.

So is waterfall back? It's a fair question when every change starts with a written spec. Marc Brooker at AWS says no. Spec-driven development pulls the design *up*, out of people's heads and into a versioned document that lives next to the code, and you only write as much of it as the next change needs ([Brooker, 2026](https://brooker.co.za/blog/2026/04/09/waterfall-vs-spec)). Birgitta Böckeler at Thoughtworks is more skeptical. After trying the current tools she wrote that she'd "rather review code than all these markdown files," and she compared specs that replace code to model-driven development, which never caught on for business software ([Böckeler, 2025](https://www.martinfowler.com/articles/exploring-gen-ai/sdd-3-tools.html)). I think they're both right. Write down what you mean, and keep it short enough that a human will actually read it.

The Agile Manifesto holds up fine. "Individuals and interactions over processes and tools" and "welcome changing requirements, even late in development" were written in 2001, and they read like advice for working with agents ([Beck et al., 2001](https://agilemanifesto.org/principles.html)). What has to change is the heavy process that grew up around Agile, all the Jira ceremony built for a world where writing code was the slow part. When an agent can open a pull request before standup ends, a long sprint planning meeting is mostly estimating the wrong thing. The conversations still matter, probably more than before. Every problem in this post got solved by talking to the person who owned the decision.

## What I'd try next

I'd pilot this on one approved change. Before anyone drafts implementation tickets, I'd ask the person who owns the business rule to confirm it. Then I'd use Copilot and Codex to trace that rule through the design and the current code. Any disagreement that could change what engineering builds would stay visible, with a person's name next to it.

I'd also ask both tools to label every claim with one of four tags:

- **Confirmed**, backed by code or an approved document I can open
- **Inferred**, a reasonable reading that someone still needs to check
- **Proposed**, a suggestion nobody has approved
- **Unknown**, which is a perfectly respectable answer

Then I'd track how long those open questions take to get resolved, and whether engineers have to reopen them once they start building. I can already tell I spend less time assembling material for a review. What I want to learn next is whether the person picking up the work gets a decision they can actually use.

Are you running two assistants side by side, or have you found a good way to keep tickets in sync with your decision records? I'd love to hear about it. Tell me what's working, and especially what isn't.

*Drafted with Codex from a Copilot-assisted retrospective, then edited with Claude. (Yes, three AI tools helped write a post about two AI tools. I see it.) Workplace examples have been generalized for publication.*

## Sources

- Beck, K., et al. (2001). _Manifesto for Agile Software Development_ and _Principles behind the Agile Manifesto_. <https://agilemanifesto.org/principles.html>
- Böckeler, B. (2025, October 15). Understanding Spec-Driven-Development: Kiro, spec-kit, and Tessl. _martinfowler.com_. <https://www.martinfowler.com/articles/exploring-gen-ai/sdd-3-tools.html>
- Brooker, M. (2026, April 9). Spec Driven Development isn't Waterfall. <https://brooker.co.za/blog/2026/04/09/waterfall-vs-spec>
- Huang, J., Chen, X., Mishra, S., Zheng, H. S., Yu, A. W., Song, X., & Zhou, D. (2024). Large Language Models Cannot Self-Correct Reasoning Yet. _ICLR 2024_. <https://arxiv.org/abs/2310.01798>
- Kim, E., Garg, A., Peng, K., & Garg, N. (2025). Correlated Errors in Large Language Models. _ICML 2025_. <https://arxiv.org/abs/2506.07962>
- Kleppmann, M. (2025, December 8). Prediction: AI will make formal verification go mainstream. <https://martin.kleppmann.com/2025/12/08/ai-formal-verification.html>
- Lee, H.-P., Sarkar, A., Tankelevitch, L., Drosos, I., Rintel, S., Banks, R., & Wilson, N. (2025). The Impact of Generative AI on Critical Thinking: Self-Reported Reductions in Cognitive Effort and Confidence Effects From a Survey of Knowledge Workers. _CHI 2025_. <https://doi.org/10.1145/3706598.3713778>
- The New Stack. (2023, May 4). Return of the Monolith: Amazon Dumps Microservices for Video Monitoring. <https://thenewstack.io/return-of-the-monolith-amazon-dumps-microservices-for-video-monitoring/>
- The New Stack. (2023, June 13). Amazon Prime Video's Microservices Move Doesn't Lead to a Monolith after All. <https://thenewstack.io/amazon-prime-videos-microservices-move-doesnt-lead-to-a-monolith-after-all/>
- Willison, S. (2026, February 7). How StrongDM's AI team build serious software without even looking at the code. <https://simonwillison.net/2026/Feb/7/software-factory/>
