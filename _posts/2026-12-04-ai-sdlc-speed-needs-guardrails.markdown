---
layout: single
title: "AI Speeds Up Coding, but Research Shows Delivery Barely Moves"
date: '2026-12-04 09:00:00'
excerpt: "AI tools speed up the part of software work that was rarely the bottleneck. Research across more than 40 papers shows where the time goes instead, mostly into review and into waiting on other teams."
header:
  teaser: /assets/images/ai-sdlc/ai-sdlc-summary.png
  og_image: /assets/images/ai-sdlc/ai-sdlc-summary.png
tags:
- ai
- software-architecture
- sdlc
- engineering-management
---

AI coding tools really do make developers faster at writing code. I use them every day and I'm not giving them back. But the evidence that any of this gets software to customers faster is a lot thinner, because typing code was never most of the job.

That's the short version of what I found reading two research reviews that together cover 42 papers on AI across the software development life cycle, published from 2021 to 2026. (Yes, 42. Douglas Adams fans, I'm sorry to report it is not the answer to everything.) I added some newer studies on business context and team coordination to my review, because I couldn't help myself. In controlled trials, developers with AI help finished small, well-defined tasks anywhere from a fifth to about half faster. Then one company tracked more than 10,000 developers. They merged about twice as many pull requests and spent nearly twice as long in review, and their organizations shipped no faster. At Decathlon China, coding and testing sped up by roughly a third, and delivery improved by about a tenth.

So where does the saved time go? It doesn't vanish. It turns into a line somewhere else. It piles up in front of your senior reviewers and at the intake desks of security, platform and data teams. It hides in validation work nobody planned for, and in the gap between what the model knows and what your business actually means. The teams that hang on to the gain do the slow, unglamorous work first. They write down what they intend in a form a machine can check, and they ask the teams downstream whether they can take more work before dumping it on them.

I wrote this for software engineers and engineering managers, and for the product and program managers who have to plan around whatever engineering promises.

<figure>
  <img src="/assets/images/ai-sdlc/ai-sdlc-summary.png" width="1600" height="900" loading="lazy" decoding="async" alt="Summary slide titled 'AI made coding faster. Delivery barely moved.' A five-step flow: Write code, 21 to 56 percent faster on well-scoped tasks in controlled trials; Review, 91 percent more review time alongside 98 percent more merged pull requests; Other teams, security, platform and data intakes whose added load nobody has measured; Validate, plausible artifacts are not validated decisions; Deliver, organizational delivery metrics flat, with Decathlon seeing coding 20 to 40 percent faster but delivery only 10 to 15 percent faster. Below, 'The keel that keeps the gains': specs with accountable owners, business vocabulary through ontologies, deterministic checks on every pull request, planning for dependent teams, and oversight tiered by risk.">
  <figcaption>The whole post on one slide, for the skimmers. I see you. Sources: Peng et al. (2023), Paradis et al. (2024), Farrag (2026) citing Faros AI, Gong &amp; Xiao (2026) and Chethan (2026).</figcaption>
</figure>

## Speed gains are real, but decreasing YoY

Four controlled studies give the best evidence on speed. They don't agree nearly as neatly as the conference keynotes would have you believe:

| Study                         | Setting                                                          | Result              |
| :---------------------------- | :--------------------------------------------------------------- | :------------------ |
| Peng et al., 2023 (GitHub)    | 95 professional developers, one bounded JavaScript task          | 55.8% faster        |
| Paradis et al., 2024 (Google) | 96 engineers, a complex enterprise-grade task                    | 21% faster          |
| Cui et al., 2026              | Field experiments at Microsoft, Accenture and a Fortune 100 firm | 26% more tasks done |
| Becker et al., 2025 (METR)    | 16 experienced developers, 246 real tasks in mature projects     | 19% slower          |

The pattern is pretty simple. The harder the work, the smaller the gain. That 56% number you've seen in a dozen slide decks came from one small, tidy task, and the study's margin of error was wide enough to sail a ferry through. On a complex enterprise task, Google measured a gain of about a fifth. And in the METR trial, experienced developers working in mature projects they knew well actually got slower with AI tools, by about a fifth, even though they expected to speed up. (I find this one both hilarious and a little too relatable.) Xu et al. (2025) found the gains went mostly to less-experienced developers, while each project's core developers wrote less of their own code and spent more time reviewing everybody else's.

Case studies of AI across the whole delivery pipeline report way bigger numbers, with lead times cut in half and deployments many times more frequent (Karuppuchamy, 2026; Ganapathi, 2025; Beshane, 2026). None of them had randomized controls, and one, a DevSecOps study, covers a single team over two sprints (Gunawan et al., 2026). Two sprints! I read these as a postcard from a well-governed pipeline, not a forecast for yours.

## The bottleneck shifted to validation and other teams

The Decathlon case is a 2026 study from the University of Hong Kong's Centre for AI, Management and Organization. It follows a technology team of about 150 people. Once coding sped up, engineers' time went to "clarifying requirements, attending cross-team coordination meetings, synchronizing dependencies, and waiting for a release." Sound familiar? One person there put it perfectly: "We thought AI would make engineers faster. Instead, it showed us engineers were never the bottleneck" (Gong & Xiao, 2026).

Google's 2025 DORA report, a survey of nearly 5,000 technology professionals, calls AI an amplifier. It turns up the volume on whatever an organization already does well, and on whatever it does badly (DORA, 2025). If your process was a mess before, congratulations, now it's a louder mess.

Review is the first place the work piles up. Farrag (2026) cites the Faros AI telemetry behind the numbers above: twice the merged pull requests, nearly twice the review time, and no change in delivery. Who does the reviewing? Usually your most senior people. The speed showed up in the editor and then sat in traffic on the way to customers.

Other teams are the second place. Most features depend on somebody else, whether that's a security review, a platform change or a sign-off from legal. If your team doubles its output and the security team's capacity stays the same, you didn't speed up. You just moved your queue onto their desk. Before rolling out AI tooling, it's worth asking a few boring questions:

- Which other teams' intakes does our work pass through?
- How long is each of those queues today?
- Has anyone actually told those teams to expect more requests, and can they handle them?

I looked hard for a study that measures this and came up empty. Nobody has published data on how AI adoption in one team changes the workload of the teams it leans on.

The closest evidence comes from a very different kind of team. You might think the fix for coordination costs is to hand more of the work to AI agents. That only works if the agents coordinate well with each other, and right now they don't. In Stanford's CooperBench, coding agents paired up to share a task did noticeably worse than agents working alone, and letting them message each other barely helped (Khatua et al., 2026). Turns out group projects are hard for robots too.

## Ontology helps AI agents with business context

The third gap is meaning. A model can write you a function that updates an order in about four seconds. It has no idea what your company counts as an order, or who has to approve a refund. Some recent studies test what happens when you hand that knowledge to an AI agent in a structured form, an ontology or knowledge graph, and check its work against it.

The one that stuck with me comes from a Siemens preprint. An engineer there gave an AI agent tools for querying factory equipment and let it type in whatever equipment IDs it thought it needed. In nearly half the test questions, it just made IDs up. When the tools only accepted IDs listed in the ontology, the fabrication stopped. The scary part is what happened to the made-up IDs. Most matched nothing, so the lookup came back empty, and the agent cheerfully reported no issues (Chethan, 2026). An invented ID turned into a false all-clear. That's the kind of bug that gets someone hurt in a factory.

A team at Oxford and the UK's STFC tried something similar with business processes. They mapped which services belong to which process, and in what order, and gave that map to an agent. It finished almost four times as many multi-step tasks as an agent working from ordinary document search, and it almost never called a service with a code that didn't exist (Khan & Farea, 2026).

A third study is a nice cold shower. Grounding answers in an ontology made them more accurate than no grounding at all, but plain old document search did about as well. The ontology helped most where the model knew the least about the field (Luong Tuan & Sanyal, 2026).

Grain of salt time. None of these are randomized trials. Two were written by the people who built the system being tested, and the Oxford team's checker draws on the same data as its map, which flatters its error rate. Still, they point the same way. An agent that knows your business vocabulary, and gets checked against it, makes fewer confident mistakes.

The original reviews already make the case that a spec is the contract for the code. I'd go one step further and call an ontology the contract for the business. It's where you write down what your words actually mean.

## Faster at the wrong thing

I've run into a related problem in my own work. Hand an AI tool a half-baked requirement and within the hour it'll give you a convincing design and working code. Nobody has checked the assumptions yet. AI doesn't remove ambiguity. It can turn ambiguity into running software faster than an organization can figure out what it actually wanted.

All that output looks like progress, right down to the green build. But a pile of artifacts isn't a validated decision. The danger isn't obviously bad work, which is easy to catch. It's plausible work, produced faster than anyone can confirm it's the right work, and then weeks later someone discovers a basic assumption was wrong and the rework begins. I've started calling that false acceleration.

There's a sneakier cost too. Code written before anyone confirms the intent quietly becomes the decision. Once something works, teams plan around it, and pretty soon the whole schedule assumes it. Questioning it now feels like rework, even though nobody ever approved it in the first place. Cheap code makes "build first, figure it out later" really tempting, but undoing a wrong decision costs just as much as it always did. What AI changes is how easily a decision nobody made turns into a system everybody depends on.

Once writing code is cheap, the slow steps are the ones that check it. Validating requirements, reviewing architecture, integration testing and getting a service ready for production still need people paying attention. So the number worth watching is how fast a team reaches an outcome that's been validated and that someone can actually support. How fast it spits out code is the wrong scoreboard.

## The bill comes later

He et al. (2025) followed open-source projects after they adopted Cursor. Velocity spiked for a bit. Static-analysis warnings and code complexity kept climbing, and the rising complexity slowed the projects down over time. It's a sugar rush, basically.

GitClear data reviewed by Michels et al. (2026) shows refactoring falling from a quarter of all changes to under a tenth, while duplicated code roughly quadrupled. That data is observational and comes from a vendor, so hold it loosely.

A survey of several hundred developers found frequent AI users did finish tasks faster, but they also reported heavier review loads and the constant mental drain of double-checking the output (Afroz et al., 2025). The effort mostly moved into checking instead of going away. To be fair, a preregistered experiment found no significant maintainability penalty from AI-assisted code (Borg et al., 2026).

Security is where I'd want an engineering manager to tap the brakes. Blain and Noiseux (2026) asked seven models to write code for hundreds of security-sensitive tasks, then checked the results with a formal verification tool. More than half had at least one vulnerability, and over a thousand of the flaws were proven exploitable. No model scored better than a D. Politely asking the models to write secure code barely helped. The authors work at the company that built the analysis tool, so weigh it like any vendor benchmark.

In a small user study, people with an AI assistant wrote less secure code than a control group and felt more confident that it was secure (Perry et al., 2022). That's the worst possible combination. Prompt injection attacks got agentic coding editors to run malicious commands in most attempts (Liu et al., 2025).

Documentation rots too. AI makes design notes cheap to write and exactly as expensive to keep true as they ever were. Generated docs go stale as the code moves, and nobody notices until someone builds on an outdated assumption. The silver lining is that the same tools are good at comparing a spec, a test suite and the code and pointing out where they disagree. Put them to work on that.

Agent context files, the AGENTS.md and CLAUDE.md files teams write to brief their tools, rarely mention security. In one study, most of these files explained how to run the tests and how the code was organized. Only about one in seven said anything about security at all (Chatlatanagulchai et al., 2025). Here's a fun homework assignment. If you keep one of these files, search it for the word "security." It takes ten seconds, and I'll wait.

## How teams keep the gains

Both reviews end up recommending specification-driven development (Alenezi, 2026a; Nguyen & Nguyen, 2026; Farrag, 2026). People own the intent, and they write it down as a spec a machine can read. The model can generate code however it likes, and deterministic checks stand between it and production like a bouncer with a clipboard. Only what passes gets in.

That raises a question the reviews mostly dodge. Who owns the spec? Writing a requirement in a machine-readable format doesn't make it right. A business rule still needs a real person in the business who owns it, and a security requirement still needs a security review. AI can help turn those decisions into executable contracts, but it shouldn't quietly become the one making them. The more directly a spec drives the code, the more it matters who signed off on it.

Some of those checks will look familiar, like contract tests and schema validation. Architectural checks are rarer. Fitness functions that run in CI can catch structural decay on each pull request before it reaches main (Mendoza et al., 2021; Bucaioni et al., 2024). What I love about them is that a check passes or fails the same way every time. It doesn't care that the reviewer is fried on a Friday afternoon. That's the same idea behind [wsg-check](https://github.com/ivanoats/wsg-check), the sustainability checker I've been building.

AI is great at proposing architectures. It'll sketch three credible designs before lunch. What it doesn't know is your existing platforms, your integration constraints, your security obligations or what your ops team can actually keep running at 2 a.m. AI can speed up architectural exploration, but it can't be accountable for the architecture. Somebody still has to make the call, write down why, and own it. For the expensive, hard-to-reverse choices, decide up front what evidence you need before committing, like a working integration or a proof of concept. For the choices that are easy to undo, go nuts.

The idea I'd steal first is tiered oversight, from Kang's Governed AI-Assisted Engineering framework. Humans approve each step of strategic work. They keep an eye on customer-facing work and step in when needed. Internal changes go to automation with monitoring (Kang, 2026). Not every change deserves the same human attention, and giving every change the same review is a great way to grow a monster queue. One caveat: Kang's claim that this keeps most of the speed comes from modeling, not real deployments.

The second review rates how much evidence stands behind each major claim:

| Claim                                                         | Evidence strength |
| :------------------------------------------------------------ | :---------------- |
| AI shortens bounded individual tasks                          | Strong (8/10)     |
| AI-generated code has systematic security flaws               | Moderate (7/10)   |
| Orchestrated multi-agent delivery beats isolated assistants   | Moderate (6/10)   |
| Specification governance reduces erosion and security defects | Moderate (5/10)   |
| AI helps experienced developers on mature codebases           | Weak (2/10)       |

Look at that bottom row. It's the claim most vendor pitches lean on, and it has the weakest evidence of the bunch.

## What it means for your role

These are my opinions, informed by the findings. They aren't findings themselves.

**Software engineers:** the spec is part of the deliverable now, so write specs a machine can check. Your agent context file counts as a spec too. Put your security and performance requirements in it, plus the business terms your agent keeps getting wrong. When a check fails, that's the system doing its job, not the system being annoying.

**Engineering managers:** expect review load to go up and staff for it, because it lands on your senior people first. Map the other teams your work depends on, and go talk to them before you ramp up, not after their queue is on fire. Measure time to a validated, supportable outcome, using lead time and change failure rate, instead of counting merged pull requests. And somebody has to write the specs and the checks. That's real work, so give it real time.

**Product and program managers:** plan on the gain of a fifth to a quarter that the trials found for realistic enterprise work. Ignore the headline number from one tiny task, and definitely ignore the dramatic number from someone else's case study. On a mature codebase, assume little gain until your own team has measured one. Add dependent teams' review and approval time to the schedule. Your requirements now feed the pipeline directly, so a fuzzy one can become a wrong implementation built at machine speed.

## What nobody has measured yet

There are no randomized trials of architectural governance, and almost none at the team or pipeline level on mature codebases. The METR trial comes closest, and it found a slowdown. Long-term data on architecture health is thin and mostly observational (He et al., 2025; Michels et al., 2026).

Nobody has measured the cross-team effect either, meaning what happens to a security, platform or data team's queue when the teams that depend on it adopt AI. And nobody has measured the energy cost of generating ten drafts to keep one across a whole engineering organization. As a guy who runs a sustainable web business, that one bugs me.

Here are the questions I'd most like someone to answer. Does specification-driven development prevent architectural erosion over a year or more, or just delay it? How much oversight do regulated systems need? And, the one I think about most as a former coding instructor, what does all this do to how junior engineers learn the craft?

## Where I'd start

If I were bringing this to a team this quarter, I'd keep it small:

1. Measure lead time, deployment frequency, change failure rate and review time now, before the tooling changes.
2. List the teams your work depends on, and ask each one how long its queue is.
3. Pick one service and write its contract as a machine-readable spec, including the business terms it uses.
4. Add an architecture fitness check that runs on every pull request.
5. Tier human oversight by risk, and put security requirements in your agent context files.

If you've ever sailed a small boat when the wind starts building, you've learned this one the wet way. More sail doesn't make you faster on its own. Past a point it just lays the boat over and you end up swimming. What lets a boat carry more sail is the keel and ballast under the water, the parts nobody bothers to photograph. AI is a whole lot more sail. Clear specs, and good relationships with the teams you depend on, are the keel.

Getting more code out of fewer people was never the hard part. The hard part is building an organization that can make good decisions at the speed AI now allows, and that starts with knowing who owns each decision. Some friction slows teams down for no good reason, and you should rip it out. Other friction is the thing standing between you and an expensive mistake, and that kind is worth keeping.

If you're working through this on your team, I'd love to hear what's piling up where. Find me on [LinkedIn](https://www.linkedin.com/in/ivanoats/) or [Bluesky](https://bsky.app/profile/ivanstorck.com) and tell me about your queue.

## How this was reported

The two reviews came from [Consensus](https://consensus.app), an AI research search engine. Yes, I used an AI tool to research a post about AI tools, and yes, it made mistakes. When I checked its figures against the original papers, the summaries got several details wrong, including who was studied, whether numbers were measured or modeled, and one paper's first author. I've fixed those. I couldn't get past the paywalls on Karuppuchamy (2026), He et al. (2025), Afroz et al. (2025), Borg et al. (2026) or Cui et al. (2026), so those figures are as the review reported them. I added the Decathlon, DORA, CooperBench and three ontology studies myself. Several sources are 2026 preprints that haven't been peer reviewed yet. Please go to the primary paper before you cite a number. Don't make me the Consensus of your blog post.

## References

### Papers from the two reviews

These are the 42 papers the Consensus reviews drew on, including a few this post doesn't cite directly.

- Afroz, S., Feng, Z.-X., Menezes, T., Kimura, K., Trinkenreich, B., Steinmacher, I., & Sarma, A. (2025). The Fast and Spurious: Developer Productivity with GenAI. _Proceedings of the 34th ACM International Conference on the Foundations of Software Engineering_. <https://doi.org/10.1145/3803437.3806710>
- Alenezi, M. (2026a). Specification-Driven Development as the Foundation of AI-Native Enterprise Software Engineering. _arXiv, abs/2607.16680_. <https://doi.org/10.48550/arxiv.2607.16680>
- Alenezi, M. (2026b). How AI Changes DevOps Performance: A Mechanism-Based Simulation. _arXiv, abs/2609.32414_. <https://doi.org/10.48550/arxiv.2609.32414>
- Aluri, Y. S. (2025). Agentic AI Frameworks for Autonomous Enterprise Software Development Workflows. _International Journal of AI, BigData, Computational and Management Studies_. <https://doi.org/10.63282/3050-9416.ijaibdcms-v6i1p122>
- Arifin, G. Y. (2026). An AI-Integrated Multi-Agent Product Development Pipeline for Autonomous Design-To-Production Software Delivery: Architecture and Evaluation. _International Journal of Scientific Interdisciplinary Research_. <https://doi.org/10.63125/bq24tw25>
- Armesto, M., & Kolb, C. (2026). Orchestrating Human-AI Software Delivery: A Retrospective Longitudinal Field Study of Three Software Modernization Programs. _arXiv, abs/2603.20028_. <https://doi.org/10.48550/arxiv.2603.20028>
- Arshad, N., Butt, T., & Iqbal, M. (2025). A Comprehensive Framework for Intelligent, Scalable, and Performance-Optimized Software Development. _IEEE Access, 13_, 74062–74077. <https://doi.org/10.1109/access.2025.3564139>
- Becker, J., Rush, N., Barnes, E., & Rein, D. (2025). Measuring the Impact of Early-2025 AI on Experienced Open-Source Developer Productivity. _arXiv, abs/2507.09089_. <https://doi.org/10.48550/arxiv.2507.09089>
- Beshane, N. K. S. (2026). GenOps: A Governance-First Architecture for Embedding Generative AI into CI/CD Pipelines. _Journal of Information Systems Engineering and Management_. <https://doi.org/10.52783/jisem.v11i1s.14322>
- Bhati, H. (2026). Agentic AI in the Software Development Lifecycle: Architecture, Empirical Evidence, and the Reshaping of Software Engineering. _arXiv, abs/2604.26275_. <https://doi.org/10.48550/arxiv.2604.26275>
- Blain, D., & Noiseux, M. (2026). Broken by Default: A Formal Verification Study of Security Vulnerabilities in AI-Generated Code. _arXiv, abs/2604.05292_. <https://doi.org/10.48550/arxiv.2604.05292>
- Borg, M., Hewett, D., Hagatulah, N., Couderc, N., Söderberg, E., Graham, D., Kini, U., & Farley, D. (2026). Echoes of AI: Investigating the downstream effects of AI assistants on software maintainability. _Empirical Software Engineering, 31_. <https://doi.org/10.1007/s10664-026-10889-1>
- Bucaioni, A., Di Salle, A., Iovino, L., Mariani, L., & Pelliccione, P. (2024). Continuous Conformance of Software Architectures. _2024 IEEE 21st International Conference on Software Architecture (ICSA)_, 112–122. <https://doi.org/10.1109/icsa59870.2024.00019>
- Bucaioni, A., Weyssow, M., He, J.-D., Lyu, Y., & Lo, D. (2025). Artificial Intelligence Support for Software Architecture Practice: A Systematic Review and Future Directions. _ACM Transactions on Software Engineering and Methodology, 35_, 1–36. <https://doi.org/10.1145/3828546>
- Chatlatanagulchai, W., Li, H., Kashiwa, Y., Reid, B., Thonglek, K., Leelaprute, P., Rungsawang, A., Manaskasemsak, B., Adams, B., Hassan, A. E., & Iida, H. (2025). Agent READMEs: An Empirical Study of Context Files for Agentic Coding. _ACM Transactions on Software Engineering and Methodology_. <https://doi.org/10.1145/3840295>
- Cui, K., Demirer, M., Jaffe, S., Musolff, L., Peng, S.-D., & Salz, T. (2026). The Effects of Generative AI on High-Skilled Work: Evidence from Three Field Experiments with Software Developers. _Management Science_. <https://doi.org/10.1287/mnsc.2025.00535>
- Eramo, R., Said, B., Oriol, M., Bruneliere, H., & Morales, S. (2024). An architecture for model-based and intelligent automation in DevOps. _Journal of Systems and Software, 217_, 112180. <https://doi.org/10.1016/j.jss.2024.112180>
- Farrag, S. E. (2026). The Productivity-Reliability Paradox: Specification-Driven Governance for AI-Augmented Software Development. _arXiv, abs/2605.01160_. <https://doi.org/10.48550/arxiv.2605.01160>
- Fawwazie, M. H. H., Daud, N., et al. (2026). Hybrid Human AI SDLC for Rapid SaaS Development: Evidence from a 60 Days Case Study. _Edumatic: Jurnal Pendidikan Informatika_. <https://doi.org/10.29408/edumatic.v10i1.34361>
- Ganapathi, J. K. (2025). AI-Driven Product Development: Cognitive Software Delivery at Enterprise Scale. _Journal of Computer Science and Technology Studies_. <https://doi.org/10.32996/jcsts.2025.7.8.99>
- Gunawan, J. A., Singgih, M. L., & Hari, G. R. V. (2026). Assessing the Impact of AI-Augmented DevSecOps on Lead Time in Agile Release Management. _F1000Research_. <https://doi.org/10.12688/f1000research.178067.1>
- He, H., Miller, C., Agarwal, S., Kästner, C., & Vasilescu, B. (2025). Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects. _Proceedings of the 23rd International Conference on Mining Software Repositories_. <https://doi.org/10.1145/3793302.3793349>
- Kang, R. (2026). Governed AI-Assisted Engineering: Graduated Human Oversight for Agentic Code Generation in Regulated Domains. _arXiv, abs/2606.22484_. <https://doi.org/10.48550/arxiv.2606.22484>
- Karuppuchamy, S. (2026). AI-Augmented Software Engineering for Rapid Feature Delivery and Operations Automation. _2026 IEEE 16th Annual Computing and Communication Workshop and Conference (CCWC)_, 0607–0614. <https://doi.org/10.1109/ccwc67433.2026.11393761>
- Kumar, U. (2023). Generative AI-Enabled Automated SDLC Orchestration for Efficient Software Delivery. _International Journal of Computer Engineering and Technology_. <https://doi.org/10.34218/ijcet_14_02_029>
- Liu, Y., Zhao, Y.-J., Lyu, Y., Zhang, T., Wang, H., & Lo, D. (2025). "Your AI, My Shell": Demystifying Prompt Injection Attacks on Agentic AI Coding Editors. _arXiv, abs/2509.22040_. <https://doi.org/10.48550/arxiv.2509.22040>
- Makieiev, O., & Kravets, N. (2026). Study of Variability of Architectural Metrics During the Evolution of a Software System in CI/CD Conditions. _Measuring and Computing Devices in Technological Processes_. <https://doi.org/10.31891/2219-9365-2026-87-36>
- Mendoza, C., Bocanegra, J., Garcés, K., & Casallas, R. (2021). Architecture violations detection and visualization in the continuous integration pipeline. _Software: Practice and Experience, 51_, 1822–1845. <https://doi.org/10.1002/spe.3004>
- Merler, M., Pan, R., Krishna, R., Tin, K.-H., Pavuluri, R., & Vukovic, M. (2026). Usage, Effects and Requirements for AI Coding Assistants in the Enterprise: An Empirical Study. _Proceedings of the 3rd International Workshop on Large Language Models For Code_. <https://doi.org/10.1145/3786181.3788727>
- Michels, D., Ghazaleh, M. A., Lazzari, F., Kassem, N., & Klein, J. (2026). Vibe Coding: Practice, Performance, Productivity, and Risk: A State-of-the-Art Review. <https://doi.org/10.48550/arxiv.2608.20446>
- Mulluri, P. K. (2026). AI-Assisted Software Architecture Design for Multi-Cloud Enterprise Environments. _International Journal on Advanced Computer Engineering and Communication Technology_. <https://doi.org/10.65521/ijacect.v15i1.2022>
- Nguyen, V. H., & Nguyen, T. (2026). SDAD: Spec-Driven Agentic Development for the AI-Native SDLC. <https://doi.org/10.48550/arxiv.2608.20341>
- P, P., M, T., & Jaslin, C. (2025). SDLC AutoPilot AI: Agentic Automation of Software Development Life Cycle. _2025 International Conference on Intelligent Computing, Information and Control Systems (ICOIICS)_, 1237–1242. <https://doi.org/10.1109/icoiics67115.2025.11390299>
- Paradis, E., Grey, K., Madison, Q., Nam, D., Macvean, A., Meimand, V., Zhang, N., & Chandra, S. (2024). How Much Does AI Impact Development Speed? An Enterprise-Based Randomized Controlled Trial. _2025 IEEE/ACM 47th International Conference on Software Engineering: Software Engineering in Practice (ICSE-SEIP)_, 618–629. <https://doi.org/10.1109/icse-seip66354.2025.00060>
- Peng, S., Kalliamvakou, E., Cihon, P., & Demirer, M. (2023). The Impact of AI on Developer Productivity: Evidence from GitHub Copilot. _arXiv, abs/2302.06590_. <https://doi.org/10.48550/arxiv.2302.06590>
- Perry, N., Srivastava, M., Kumar, D., & Boneh, D. (2022). Do Users Write More Insecure Code with AI Assistants? _Proceedings of the 2023 ACM SIGSAC Conference on Computer and Communications Security_. <https://doi.org/10.1145/3576915.3623157>
- Rajbhoj, A., Somase, A., Kulkarni, P., & Kulkarni, V. (2024). Accelerating Software Development Using Generative AI: ChatGPT Case Study. _Proceedings of the 17th Innovations in Software Engineering Conference_. <https://doi.org/10.1145/3641399.3641403>
- Serafini, R., Yardim, A., & Naiakshina, A. (2025). Exploring the Impact of Intervention Methods on Developers' Security Behavior in a Manipulated ChatGPT Study. _Proceedings of the 2025 CHI Conference on Human Factors in Computing Systems_. <https://doi.org/10.1145/3706598.3713989>
- Vella, S., Ferworn, A., & Sharieh, M. (2026). ATeam: Governance-Aware LLM-Assisted Software Sustaining Engineering for Enterprise Systems. _2026 6th International Conference on Electrical, Computer and Energy Technologies (ICECET)_, 1–6. <https://doi.org/10.1109/icecet65726.2026.11633274>
- Venkataraman, M., Menon, K., & Senapati, A. (2026). Enhancing Software Delivery Performance through AI-Driven Observability and Intelligent Automation. _International Journal of Computer Science and Engineering Innovations_. <https://doi.org/10.64137/31079458/ijcsei-v2i1p107>
- Watanabe, M., Li, H., Kashiwa, Y., Reid, B., Iida, H., & Hassan, A. E. (2025). On the Use of Agentic Coding: An Empirical Study of Pull Requests on GitHub. _ACM Transactions on Software Engineering and Methodology, 35_, 1–24. <https://doi.org/10.1145/3798166>
- Xu, F., Medappa, P. K., Tunç, M., Vroegindeweij, M., & Fransoo, J. (2025). AI-Assisted Programming Decreases the Productivity of Experienced Developers by Increasing the Technical Debt and Maintenance Burden. <https://doi.org/10.48550/arxiv.2510.10165>

### Sources I added

- Chethan, G. (2026). The Semantic Training Gap: Ontology-Grounded Tool Architectures for Industrial AI Agent Systems. _arXiv, abs/2605.11234_. <https://doi.org/10.48550/arxiv.2605.11234>
- DORA. (2025). _State of AI-assisted Software Development_. Google Cloud. <https://cloud.google.com/resources/content/2025-dora-ai-assisted-software-development-report>
- Gong, J., & Xiao, L. (2026). _Compressing Coordination with AI at Decathlon China_. HKU Centre for AI, Management and Organization. <https://camo.hku.hk/wp-content/uploads/2026/03/2026-03-30_Decathlon_Edited-1.pdf>
- Khan, S., & Farea, A. (2026). Grounding LLM Agents in Business Processes: Process-Aware Knowledge Graphs for Reliable Multi-Step Service Invocation. _arXiv, abs/2610.37242_. <https://doi.org/10.48550/arxiv.2610.37242>
- Khatua, A., Zhu, H., et al. (2026). CooperBench: Why Coding Agents Cannot be Your Teammates Yet. _arXiv, abs/2601.13295_. <https://doi.org/10.48550/arxiv.2601.13295>
- Luong Tuan, T., & Sanyal, A. (2026). Ontology-Constrained Neural Reasoning in Enterprise Agentic Systems: A Neurosymbolic Architecture for Domain-Grounded AI Agents. _arXiv, abs/2604.00555_. <https://doi.org/10.48550/arxiv.2604.00555>
