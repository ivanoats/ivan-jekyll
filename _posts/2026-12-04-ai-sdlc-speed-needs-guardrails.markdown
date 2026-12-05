---
layout: single
title: "AI Made Coding Faster. Delivery Barely Moved."
date: '2026-12-04 09:00:00'
excerpt: "AI tools speed up the part of software work that was rarely the bottleneck. Research across more than 40 papers shows where the time goes instead: review queues, other teams' intakes and business context the model never had."
header:
  teaser: /assets/images/ai-sdlc/ai-sdlc-summary.png
  og_image: /assets/images/ai-sdlc/ai-sdlc-summary.png
tags:
- ai
- software-architecture
- sdlc
- engineering-management
---

AI coding tools make developers faster at writing code. The evidence that this makes software reach customers faster is much weaker, because writing code is only one part of getting software into customers' hands.

That is the clearest finding from two research reviews covering 42 papers on AI across the software development life cycle, published between 2021 and 2026, plus newer studies I added on business context and team coordination. Controlled trials found developers finished well-scoped tasks 21–56% faster with AI help. But a telemetry study of more than 10,000 developers found merged pull requests up 98%, review time up 91%, and organizational delivery metrics flat. At Decathlon China, AI made coding and testing 20–40% faster while overall delivery improved only 10–15%.

The saved time doesn't disappear. It turns into a queue somewhere else: in front of senior reviewers, at the intake desks of security, platform and data teams, in validation work nobody planned for, and in the gap between what the model knows and what the business means. The studies point to the same fix. Teams that write their intent down as checkable specifications, give agents the business vocabulary they lack, and plan for the capacity of the teams they depend on keep more of the gain.

This post is for software engineers, engineering managers, and the product and program managers who plan around what engineering says it can deliver.

<figure>
  <img src="/assets/images/ai-sdlc/ai-sdlc-summary.png" width="1600" height="900" loading="lazy" decoding="async" alt="Summary slide titled 'AI made coding faster. Delivery barely moved.' A five-step flow: Write code, 21 to 56 percent faster on well-scoped tasks in controlled trials; Review, 91 percent more review time alongside 98 percent more merged pull requests; Other teams, security, platform and data intakes whose added load nobody has measured; Validate, plausible artifacts are not validated decisions; Deliver, organizational delivery metrics flat, with Decathlon seeing coding 20 to 40 percent faster but delivery only 10 to 15 percent faster. Below, 'The keel that keeps the gains': specs with accountable owners, business vocabulary through ontologies, deterministic checks on every pull request, planning for dependent teams, and oversight tiered by risk.">
  <figcaption>The post on one slide. Sources: Peng et al. (2023), Paradis et al. (2024), Farrag (2026) citing Faros AI, Gong &amp; Xiao (2026) and Chethan (2026).</figcaption>
</figure>

## The bottleneck wasn't where we thought

The Decathlon case, a 2026 study from the University of Hong Kong's Centre for AI, Management and Organization, follows a technology team of about 150 people. Once coding sped up, engineers' time went to "clarifying requirements, attending cross-team coordination meetings, synchronizing dependencies, and waiting for a release." One person there summed it up: "We thought AI would make engineers faster. Instead, it showed us engineers were never the bottleneck" (Gong & Xiao, 2026).

Google's 2025 DORA report, a survey of nearly 5,000 technology professionals, describes AI as an amplifier. It magnifies whatever an organization already does well, and whatever it does badly (DORA, 2025).

The review-time numbers show the first place the work piles up. Farrag (2026) cites the Faros AI telemetry behind the figures above: twice the merged pull requests, nearly twice the review time, no change in delivery. Reviewers are usually the most senior people on the team. The speed showed up in the editor and stalled before it reached customers.

The second place is other teams. Most features depend on someone else: a security review, a platform change, a data team's pipeline, a legal sign-off. If your team doubles its output and the security team's capacity stays the same, you haven't sped up. You've moved your queue onto them. Before a team rolls out AI tooling, it's worth asking a few plain questions:

- Which other teams' intakes does our work pass through?
- How long is each queue today?
- Has anyone told those teams to expect more requests, and can they absorb them?

I couldn't find a study that measures this directly. Nobody has published data on how AI adoption in one team changes the workload of the teams it depends on. Coordination research on AI agents themselves isn't encouraging, though. In Stanford's CooperBench, coding agents paired up to share work succeeded about 30% less often than agents working alone, and letting them talk to each other barely helped (Khatua et al., 2026).

## The business context the model doesn't have

The third gap is meaning. A model can write a function to update an order. It doesn't know what your company counts as an order, which statuses are legal, or who has to approve a refund. Recent studies test what happens when you hand that knowledge to an AI agent in structured form, as an ontology or knowledge graph, and check its output against it.

The most striking result comes from a Siemens preprint on industrial AI agents. When the agent could fill in tool parameters freely, it invented equipment identifiers in 31 of 72 queries, or 43%. When the parameters were limited to values defined in the ontology, that fell to zero. Worse than the invention itself: in 27 of the 31 bad calls, the lookup came back empty and the agent reported "no issues" (Chethan, 2026). A made-up ID turned into a false all-clear.

Researchers at Oxford and the UK's STFC built a knowledge graph of business processes and the services behind them. With it, an agent completed 39% of multi-step tasks, against 10% for a standard retrieval setup, and nearly stopped calling services with invented codes: 3 invalid calls in 101, against 100 in 127 (Khan & Farea, 2026).

A third study measured accuracy on enterprise tasks across three models. Answers grounded in an ontology scored 0.77, against 0.58 for ungrounded answers. Plain document retrieval did about as well as the ontology, at 0.83. Grounding helped most where the model knew least about the domain (Luong Tuan & Sanyal, 2026).

All three come with caveats. The Siemens and enterprise-ontology papers were written by people who built the systems they test, and the Oxford validator shares metadata with its own graph, so its low error rate is partly by design. None are randomized trials. The direction is consistent, though: an agent given a defined business vocabulary, and checked against it, makes fewer confident mistakes.

That extends an idea the original reviews already push. A spec is the contract for the code. An ontology is the contract for the business: what the nouns mean, which states are allowed and who signs off.

## Faster at the wrong thing

I've seen the same pattern in my own work. Give an AI tool a half-finished requirement and it will hand back a convincing design, a stack of tickets and working code within the hour. Nobody has checked the assumptions yet. AI doesn't remove ambiguity. It can turn ambiguity into implementation faster than an organization can resolve it.

That output looks like progress. There are requirements documents, architecture diagrams and passing builds. But an artifact is not a validated decision. The risk isn't obviously bad work. It's plausible work, produced faster than anyone can confirm it's the right work, followed weeks later by the discovery that a basic assumption was wrong and the rework that comes with it. I've started calling that false acceleration.

There's a second cost. Code written before anyone confirms the intent starts to become the decision. Once something works, teams plan around it. Tests get written, integrations take shape, and the schedule starts to assume the solution that's already there. Going back to question the assumption now looks like rework, even though nobody ever approved it. Cheap code makes it tempting to build first and clarify later, but reversing a wrong decision costs as much as it ever did. AI changes how easily a decision nobody made turns into a system everyone depends on.

Once generating code is cheap, the slow steps are the ones that check it: validating requirements, reviewing architecture, integration testing and getting a service ready to run in production. So the number to watch is how quickly a team reaches an outcome that has been validated and that someone can support, not how quickly it generates code.

## The speed gains are real, and narrow

The strongest evidence on speed comes from four controlled studies, and they don't agree as neatly as headlines suggest:

| Study                         | Setting                                                             | Result              |
| :---------------------------- | :------------------------------------------------------------------ | :------------------ |
| Peng et al., 2023 (GitHub)    | 95 professional developers, one bounded JavaScript task             | 55.8% faster        |
| Paradis et al., 2024 (Google) | 96 engineers, a complex enterprise-grade task                       | 21% faster          |
| Cui et al., 2026              | Field experiments at Microsoft, Accenture and a Fortune 100 firm    | 26% more tasks done |
| Becker et al., 2025 (METR)    | 16 experienced developers, 246 real tasks in mature projects        | 19% slower          |

The 55.8% figure shows up in a lot of slide decks. It comes from 95 recruited developers (70 finished) on a single, well-bounded JavaScript task, and its confidence interval runs from 21% to 89%. Google's trial found about 21%, also with a wide interval. As tasks got more complex and developers knew their codebase better, the gain shrank. In the METR trial it reversed: experienced open-source developers working on mature projects were 19% slower with AI tools allowed, even though they and outside experts had predicted a speedup (Becker et al., 2025).

Xu et al. (2025) saw the same split from another angle. AI help raised productivity mostly for less-experienced developers, while core developers reviewed 6.5% more code and wrote 19% less of their own.

Studies of whole-lifecycle enterprise deployments report much bigger numbers:

| Metric                                | Reported outcome                 | Study design                      |
| :------------------------------------ | :------------------------------- | :-------------------------------- |
| Cycle and lead time                   | 40–67% shorter                   | Case studies                      |
| Lead time, AI-augmented DevSecOps     | 39.2% shorter (Cohen's d = 1.32) | One team, two sprints, no control |
| Deployment cycle time, GenOps         | 55.7% shorter                    | 15,847 deployments, three orgs    |
| Deployment frequency                  | Up to 20×                        | Case studies                      |
| Defect rates                          | Up to 90% lower                  | Multi-industry case studies       |

Sources: Karuppuchamy (2026), Kumar (2023), Ganapathi (2025), Gunawan et al. (2026), Beshane (2026).

None of these had randomized controls. The DevSecOps study covers one team over two sprints, and in places calls its own baseline hypothetical. I read them as what's possible in a well-governed pipeline, not what a team should expect. It's worth noting that the governance-first designs report some of the strongest results.

## The costs show up later

He et al. (2025) followed open-source projects after they adopted Cursor. Velocity spiked briefly. Static-analysis warnings and code complexity kept climbing, and the rising complexity slowed the projects down over time.

GitClear data reviewed by Michels et al. (2026) shows refactoring falling from 25% of all changes to under 10%, while duplicated code rose about fourfold. That data is observational and vendor-produced, so hold it loosely.

A survey of 415 practitioners found frequent AI users did finish tasks faster, but reported heavier review burden and constant mental load from checking the output (Afroz et al., 2025). The effort moved more than it shrank. In fairness, a preregistered experiment with 151 developers found no significant maintainability penalty from AI-assisted code (Borg et al., 2026).

Security is where I'd want an engineering manager to slow down. Blain and Noiseux (2026) gave 500 security-critical prompts to seven models and ran the 3,500 results through a formal verification tool. 55.8% had at least one vulnerability, and 1,055 findings were proven exploitable with concrete inputs. No model scored better than a D. Asking explicitly for secure code lowered the rate by only four percentage points in a 50-prompt test. The authors work at the company that built the analysis tool, so weigh it like any vendor benchmark.

In a user study of 47 people, those with an AI assistant wrote less secure code than a control group and were more confident it was secure (Perry et al., 2022). Prompt injection attacks got agentic coding editors to run malicious commands up to 84% of the time (Liu et al., 2025).

Documentation drifts too. AI makes it cheap to produce requirements, design notes and READMEs, but not cheap to keep them true. Generated docs go stale as the code moves, and nobody notices until someone builds on an outdated assumption. The same tools could help here: they're good at comparing a spec, a test suite and the code and pointing out where they disagree.

Agent context files, the AGENTS.md and CLAUDE.md files teams write to brief their tools, rarely mention security. In one study, 75.9% described test procedures and 68.1% described architecture, but only 14.8% said anything about security (Chatlatanagulchai et al., 2025). If you keep one of these files, search it for the word "security." It takes ten seconds.

## What the teams that keep the gains do

Both reviews land on specification-driven development (Alenezi, 2026a; Nguyen & Nguyen, 2026; Farrag, 2026). People own the intent. The intent is written down as a machine-readable spec. The model is free to generate code any way it likes, and deterministic checks sit between generation and production. Only what passes ships.

That raises a question the reviews mostly skip: who owns the spec? Writing a requirement in a machine-readable format doesn't make it correct. Business rules still need a business owner, architectural constraints need someone with authority over the architecture, and security requirements need a security review. AI can help turn those decisions into executable contracts. It shouldn't quietly become the one making them. The more directly a spec drives the code, the more its ownership and sign-off matter.

Some of those checks are familiar, like contract tests and schema validation. Architectural checks are less common. Fitness functions that run in CI can catch structural decay on each pull request before it reaches main (Mendoza et al., 2021; Bucaioni et al., 2024). The point is that a check passes or fails the same way every time. It doesn't depend on a reviewer's attention on a busy Friday. That's the same thinking behind [wsg-check](https://github.com/ivanoats/wsg-check), the sustainability checker I've been building.

AI is good at proposing architectures. It can sketch three credible designs before lunch. What it doesn't know is your existing platforms, your integration constraints, your security obligations or what your operations team can actually run. AI can speed up architectural exploration. It can't take over architectural accountability. Someone still has to make the decision, write down why, and own it. For the expensive, hard-to-reverse choices, it helps to name the evidence you need before committing, such as a working integration, a security check or a proof of concept, and to move freely on the choices that are easy to undo.

The idea I'd borrow first is tiered oversight, from Kang's Governed AI-Assisted Engineering framework. Humans stay in the loop for strategic work, supervise from above for customer-facing work, and let automation with monitoring handle internal changes (Kang, 2026). Not every change needs the same human attention. Giving every change the same review is one way review queues balloon. Kang's claim that this keeps 84–97% of agentic speed comes from modeling, not deployments.

The second review rates how much evidence stands behind each major claim:

| Claim                                                         | Evidence strength |
| :------------------------------------------------------------ | :---------------- |
| AI shortens bounded individual tasks                          | Strong (8/10)     |
| AI-generated code has systematic security flaws               | Moderate (7/10)   |
| Orchestrated multi-agent delivery beats isolated assistants   | Moderate (6/10)   |
| Specification governance reduces erosion and security defects | Moderate (5/10)   |
| AI helps experienced developers on mature codebases           | Weak (2/10)       |

The claim most vendor pitches lean on is the bottom row, and it's the weakest.

## What it means for your role

These are my recommendations, drawn from the findings, not findings themselves.

**Software engineers:** the spec is now part of the deliverable, so write specs a machine can check. Your agent context file is a spec too. Put your security and performance requirements in it, along with the business terms your agent keeps getting wrong. Treat a failing check as the system doing its job.

**Engineering managers:** expect review load to rise and staff for it, because it lands on your senior people. Map the other teams your work depends on and talk to them before you ramp up, not after their queue fills. Measure time to a validated, supportable outcome, using lead time and change failure rate, rather than merged pull requests. Somebody has to write the specs, ontologies and checks. That's real work.

**Product and program managers:** plan on the 21–26% the trials found for realistic enterprise work, not the 56% from a single bounded task or the 20× from someone else's case study. On a mature codebase, assume little gain until your team has measured one. Add dependent teams' review and approval time to the schedule. Your requirements now feed the pipeline directly, so a vague one can become a wrong implementation built at machine speed.

## What nobody has measured yet

There are no randomized trials of architectural governance, and almost none at the team or pipeline level on mature codebases. The METR trial comes closest, and it found a slowdown. Long-term data on architecture health is thin and mostly observational (He et al., 2025; Michels et al., 2026).

Nobody has measured the cross-team effect either: what happens to a security, platform or data team's queue when the teams that depend on it adopt AI. Nor has anyone measured the energy cost of generating ten drafts to keep one, at the scale of a whole engineering organization.

The questions I'd most like answered: does specification-driven development prevent architectural erosion over a year or more, or only delay it? How much oversight do regulated systems need? And what does all this do to how junior engineers learn the craft?

## Where I'd start

If I were bringing this to a team this quarter, I'd keep it small:

1. Measure lead time, deployment frequency, change failure rate and review time now, before the tooling changes.
2. List the teams your work depends on, and ask each about its current queue.
3. Pick one service and write its contract as a machine-readable spec, including the business terms it uses.
4. Add an architecture fitness check that runs on every pull request.
5. Tier human oversight by risk, and put security requirements in your agent context files.

Anyone who has sailed a small boat in a building breeze learns that more sail doesn't make you faster on its own. Past a point it lays the boat over. What lets a boat carry more sail is the keel and ballast under the water, the parts nobody photographs. AI is a lot more sail. The specs, the shared vocabulary and the teams you depend on are the keel.

Getting more code from fewer people was never the hard part. The hard part is building an organization that can make good decisions at the speed AI now allows. That takes clearer requirements, clear ownership, earlier architectural review and faster feedback. Some friction slows teams down for no reason, and it should go. Other friction is what stops an expensive mistake, and it's worth keeping. AI makes building software faster. Engineering discipline is what makes that speed last.

## How this was reported

The two reviews came from [Consensus](https://consensus.app), an AI research search engine. I checked their figures against the original papers, and the summaries got several details wrong, including who was studied, whether numbers were measured or modeled, and one paper's first author. I've corrected those. I couldn't read Karuppuchamy (2026), He et al. (2025), Afroz et al. (2025), Borg et al. (2026) or Cui et al. (2026) past their paywalls, so those figures are as the review reported them. I added the Decathlon, DORA, CooperBench and three ontology studies myself. Several sources are 2026 preprints that haven't been peer reviewed. Go to the primary paper before you cite a number.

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
