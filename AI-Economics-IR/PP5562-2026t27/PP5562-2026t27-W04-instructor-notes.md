# PP5562 — Week 04. Productivity, evidence, and diffusion

**Tuesday, 2 February 2027 | 180 minutes**  
Deck input: `PP5562-W04-prod-diffusion-deck.tex`  
Instructor notes. The graded exercise is a separate document, not included in the teaching deck.

## 1. Intellectual purpose

**Question.** When do workplace gains become economy-wide gains?

Last week we established that absolute productivity changes need not translate into changes in comparative advantage or employment. This week introduces two further instruments: identifying a credible causal comparison and aggregating heterogeneous conditional effects. We want students to learn that a convincing estimate from one workplace is neither a prediction of diffusion nor a national growth forecast.

| Component | What Week 04 delivers |
|---|---|
| Analytical tool | Counterfactual identification, selection, weighted aggregation, adoption margins, external validity, and the distinction between productivity level and growth. |
| Mechanism | Access may raise output per hour through changes in task allocation and worker learning; benefits can differ by worker and firm. Aggregate reach depends on adoption, complementary capabilities, and the distribution of effects. |
| Evidence and worked example | BLR's staggered deployment in a customer-support workplace; NI's randomized access at Alibaba; WB26's regional adoption evidence. A simple comparison-of-changes calculation and a conditional aggregation exercise. |
| Independent application and check | Graded exercise on Weeks 01–03 only; subsequent formative weighted extrapolation and revised heterogeneous-effect case. |
| Boundary | Identification within a study does not establish transferability; conditional real-output arithmetic does not establish net value added, household welfare, or sustained national growth. |

**Central intellectual advance:** We can separate three questions that are often conflated: What is the effect of AI access in a studied setting? How much of the economy can profitably use the technology? What would happen to aggregate economic outcomes once demand, prices, inputs, and institutions adjust?

The first is an empirical identification question. The second is an adoption and diffusion question. The third requires a broader economic model and evidence. Week 05 will investigate the complementary constraints that limit diffusion.

## 2. Preparation and readings

The live syllabus permits **at most 30 pages**. Preserve the assigned excerpts and editions; no additional student research is needed.

| Reading | Syllabus assignment | Purpose in class |
|---|---|---|
| BLR | Selected pages within printed pp. 889–898 and 915–924, at most 14 pages | Setting, published findings, identification logic, and heterogeneous effects. |
| NI | Experimental design, main results, and quality/heterogeneity evidence, at most 8 pages | Contrast randomized access with staggered rollout; distinguish actual use from access; speed from quality. |
| WB26 | Printed pp. 55–56 and 58–63 (8 pages) | Distinguish individual use from firm adoption; interpret regional diffusion evidence and reported barriers to adoption. |

- **BLR:** Erik Brynjolfsson, Danielle Li, and Lindsey Raymond (2025), *Generative AI at Work*, QJE 140(2), 889–942. [Published paper](https://doi.org/10.1093/qje/qjae044). Use the final version: 5,172 agents; 15% increase in issues resolved per hour on average. Do not accidentally substitute the earlier NBER working-paper estimate of 14%. The published article identifies a predominantly Philippine setting; the 80% figure is discussed on printed p. 927, outside the assigned bounds, and may be supplied verbally as background rather than adding reading. Most workers serve US customers. The paper's heterogeneity result is particularly relevant to internationally traded services and worker learning.
- **NI:** Xiao Ni, Yiwei Wang, Tianjun Feng, Lauren Xiaoyan Lu, Yitong Wang, and Congyi Zhou (2026), *Generative AI in Action: Field Experimental Evidence from Alibaba's Customer Service Operations*, [arXiv:2603.29888](https://arxiv.org/abs/2603.29888v3). Use arXiv version 3 in the Library. It studies assigned access, voluntary use, speed, ratings, and repeated contacts about the same issue. Top performers are relative to a junior cohort, not necessarily veteran workers. It remains a working paper.
- **WB26:** World Bank (October 2026), *Riding the AI Wave*, East Asia and Pacific Economic Update, Chapter 2, *AI Adoption, Adaptation, and Advancement in East Asia and Pacific*. [Report page](https://www.worldbank.org/en/publication/east-asia-and-pacific-economic-update). Use the chapter opening and one adoption comparison; the report finds rising regional adoption below advanced-economy levels and stresses complementary skills and infrastructure. Adoption/adaptation rather than frontier invention is central for most regional economies.

**Suggested excerpt production:** BLR printed pp. 889–894 and 915–922 (14 pages) and NI v3 pp. 1, 9–10, 13–14, and 19–21 (8 pages) are candidate selections within the syllabus limits. BLR's introduction provides an overview of rollout and findings; instructor supplies the schematic identification explanation, rather than expanding the reading into the full methods section. For NI, use its design and results text rather than requiring students to decode the full regression tables. 
For WB26, assign printed pp. 55–56 and 58–63
(8 pages), from the published October 2026 report
in the Library. Particular attention should go to
the distinction between individual use and
organizational adoption (p. 59), and Figures 2.3,
2.5, and 2.6 (pp. 60, 62, and 63). Total assigned
reading: 30 pages.


**Assessment logistics:** Retrieve the agreed conceptually oriented Week 04 candidate from our assessment-design work, finalize it before the class, and keep it separate from the public deck and notes distributed to students. It carries 15%, lasts 25 minutes, and assesses Weeks 01–03 only. Give the Week 03 independent practice and reference sheet in advance, with self-check answers. Do not introduce additional graded work.

## 3. 0–15 minutes — Retrieval and response to feedback

### 0–6: Independent diagnostic

Home and its trading partner each double productivity in export services. Manufacturing productivity remains unchanged. Home output rises by half.

1. Does comparative-advantage ranking change in the labour-only model?
2. What happens to home labour hours under the stipulated output response?
3. What does the before–after comparison fail to establish?

### 6–11: Worked response

Sample verbal or short Canvas responses only after individual reasoning. Do not display answers until the diagnostic ends.

Both opportunity costs of services halve, so their ordering is unchanged. Home labour hours become 1.5/2 = 0.75 of their original level. The direction of realized employment and welfare still depends on hours per worker and wider adjustment. The observed change is not the no-adoption counterfactual. The diagnostic uses only Weeks 01–03, with no new identification technique required.

### 11–15: Respond to Week 03 anonymous feedback

The corresponding slide is intentionally generic. Replace the verbal example with the actual aggregate feedback. Identify one or two recurring misunderstandings and explain how instruction will respond. If students found numerical notation daunting, work from the verbal relationship first. If they invert ratios, return to the units of opportunity cost. Do not report imagined feedback or change assessment criteria. If no substantial issue emerges, use the time to make the distinction between a conditional result and a causal claim explicit.

## 4. 15–65 minutes — Instructor-led analysis

### 15–30: From before–after changes to a credible counterfactual

Begin with an economic question: an agent resolves more customer issues per hour after access to AI. How much of that improvement did AI cause? We need a definition of output, quality, and a credible no-AI comparison.

| Issues resolved per hour | Before | After |
|---|---:|---:|
| AI users | 10 | 14 |
| Comparison workers | 8 | 10 |

Ask students first whether the observed improvement of four issues per hour could entirely reflect AI. The comparison group also improves by two. If without AI the user group would have experienced the same **absolute** change, its counterfactual after-period productivity is 12. The implied additional gain is 2 issues per hour (14 − 12), equivalent to about 16.7% of that counterfactual level if a percentage is needed. The percentage is optional; the point is the counterfactual, not a second calculation.

The simple difference-in-changes calculation is (14 − 10) − (10 − 8) = 2. Explain in words before displaying it. This is the intuition behind difference-in-differences, not an introduction to a full econometrics course. Equal initial levels are not required. Parallel untreated changes in levels, no relevant differential shocks, and no interfering spillovers are substantive assumptions. Parallel pre-treatment trends help assess plausibility but cannot prove the unobserved post-treatment counterfactual. A comparison based on percentage growth would imply a different assumption and a different counterfactual; do not conflate the two.

**Likely question:** Why not compare 14 with 10 directly? Because initial productivity already differed. Why not treat the whole increase of 4 as AI's effect? Because general changes in training, case mix, or business conditions can raise productivity in both groups. Explain selection in plain language before using its name.

### 30–44: BLR — Identify the empirical question in an actual paper

Use the published article, not the early working paper. The setting is a chat-based support operation in which agents receive AI-generated suggestions they may ignore or edit. The paper examines staggered access among 5,172 agents; most are based in the Philippines. The authors report an average increase of 15% in issues resolved per hour and considerable heterogeneity.

Explain the diagram in the deck: different agents receive access at different times. Before access, their observations can help construct comparisons for already-treated groups, subject to the design and assumptions. The figure is schematic, not the paper's actual rollout timeline. The study is not a randomized trial; timing and selection can matter. For instructor background, the rollout depended in part on the capacity of trainers and scheduling across time zones. This helps motivate why staggered access may offer useful comparisons without claiming it is exogenous merely because it is staggered.

The paper estimates impacts of access to AI assistance rather than simply comparing voluntary users with non-users. Workers with less experience or lower initial skill improve most on speed and quality, while highly skilled workers see little speed gain and some deterioration in quality. One explanation is access to useful practices that inexperienced workers have not yet acquired. The paper also reports evidence concerning worker learning and fluency. Do not assume that a lower-performing worker always benefits most, or that AI necessarily substitutes for every kind of skill.

Ask students what the output measure misses. If more issues are closed quickly but customers must return repeatedly, the organization may have improved an administrative measure while failing its substantive objective. Quality measures matter; the BLR paper investigates quality as well as speed. Introduce NI after the break as a second design and an especially useful comparison of quality measures.

### 44–58: Weighted aggregation and adoption

**Conjecture:** If adopting firms achieve 15% more output, does the economy obtain a 15% gain? Students should articulate why not before seeing a formula.

For a common, additive real-output measure at fixed prices, let s_i denote the initial output share of group i and g_i its proportional output change. The direct aggregate change is the sum of the shares multiplied by their respective gains. For a national value-added calculation, use compatible value-added measures rather than adding firms' gross sales and double-counting intermediate inputs. The calculation in this class is an accounting illustration under controlled assumptions; it does not transform an estimate of issues per labour hour into a causal estimate of GDP.

First example: adopting firms produce one fifth of initial output, and realize 15% additional output at unchanged inputs; other firms do not change. The aggregate direct gain is 3%. If adopting firms account for half of output, it is 7.5% under the same conditional gain. Firm counts are not the same as output weights, and adoption shares must refer to a stated denominator.

Second example, supplied estimates: established adopters account for 20% of baseline output and gain 10%; new adopters account for 30% and gain 20%; other firms account for 50% and gain zero. The direct aggregate gain is 8%. If new adopters were less capable, they might gain less, not more. The point is to interrogate heterogeneity, not drill weighted arithmetic. In this example the assumed output gains are not estimates drawn from BLR.

Ask: why might a low initial capability increase the potential return to AI in a well-organized firm but reduce the realized return in an organization unable to use the tool at all? This is a bridge to Week 05, not a premature prescription for industrial policy.

### 58–65: Level versus growth, and model boundary

The deck's log-output diagram contrasts a one-time upward shift, after which the original trend resumes, with a sustained change in trend growth. A productivity innovation might increase output during transition; permanent acceleration of growth requires a mechanism continuing to raise productivity or the scale of productive activity. Diffusion can generate a sequence of gains but eventually may saturate. Distinguish an output-level gain at a particular date from a permanently higher growth rate.

Close with assumptions. A workplace productivity measure is not value added or national welfare. It may reflect changes in worker time at unchanged output, additional AI capital or intermediate inputs, quality, prices, market demand, firm competition, or displacement. Different effects on employment matter too. Recall Weeks 01–03 without repeating all their conclusions.

## 5. 65–90 minutes — Graded individual analytical exercise I

The current syllabus provides that this exercise **replaces**, rather than supplements, the normal individual-practice block. It is marked out of 100 and contributes 15% to the final course grade. It covers Weeks 01–03 only. Students should not need today's empirical design or aggregation material to answer it.

Distribute the separate case and the same instructor-supplied reference sheet given in advance. Allow a basic calculator. No own course notes, outside materials, communication, or generative AI. Normal School accommodation procedures apply. Collect responses at the end of 25 minutes. Do not display the actual graded questions in the teaching deck or release worked solutions before collection. The reminder frame displays the published 40/30/30 rubric. Do not modify it.

### Confidential instructor candidate — not for distribution with these notes

This is the conceptually oriented candidate agreed in our earlier discussion, not a new final assessment. It should be separated into a student handout and marking sheet when approved. Use the existing candidate rather than the earlier more numerical set, unless we subsequently decide otherwise.

An Asian economy historically relies on garment manufacturing to absorb workers from agriculture and develops an export-services industry. Its partner is initially more productive in both. The opportunity cost of services, in garments forgone, is initially 2 at home versus 1 abroad; after domestic AI adoption, 1/2 at home versus 1 abroad. For this comparison assume labour-only technology, negligible AI-service costs, unchanged garment productivity, and unchanged partner technology. AI quadruples cases per worker at home; realized output doubles at unchanged quality. Foreign demand also rises partly because competing suppliers elsewhere face disruptions. The government celebrates a new development pathway.

- Q1 (30): Explain the change in comparative advantage, despite the partner's greater initial absolute productivity.
- Q2 (35): Work out the conditional change in employment at unchanged hours per worker; explain what realized output increase would preserve employment and why this matters for labour absorption.
- Q3 (35): Evaluate the government's development claim. Separate what the supplied evidence establishes from the causal assumption and the missing evidence on workers and households.

**Answer outline:** Relative cost ranking reverses in the stipulated model. Quadrupled labour productivity and doubled output imply half the original labour requirement; realized output must quadruple to preserve it if human labour per unit and other conditions remain as stated. This does not establish actual employment headcount without the hours assumption or worker transitions elsewhere. The foreign demand shift prevents attributing the entire observed expansion to adoption. Compare a credible no-adoption path and investigate productive employment alternatives, earnings, and household welfare. Do not require knowledge of difference-in-differences, weighted sector output, or any Week 04 concept.

| Marking allocation | Tools | Evidence, assumptions, counterfactual | Interpretation, limitations, clarity | Total |
|---|---:|---:|---:|---:|
| Q1 | 20 | 5 | 5 | 30 |
| Q2 | 15 | 10 | 10 | 35 |
| Q3 | 5 | 15 | 15 | 35 |
| Total | 40 | 30 | 30 | 100 |

Allow concise prose and a correctly reasoned verbal calculation. Credit defensible qualifications; do not require agreement with the government's conclusion. Penalize propagated arithmetic errors once. Timing: 3 minutes to read, 6/7/9 minutes for the three questions. These are estimates, not piloted timings. Retain the simpler employment calculation rather than returning to the much denser previous assessment. The reference sheet draft is in Week 03 instructor notes.

### 90–100: Break

Collect all assessment materials before students leave. No group task. Feedback on assessment I is provided separately after marking and before assessment II; use common errors to improve future teaching, not to alter the assessment rules. The afternoon/second-half teaching does not disclose or discuss the live assessment answers. Schedule concise class feedback or a worked explanation in Week 05 or 06 after marking.

## 6. 100–135 minutes — Evidence, external validity, and regional diffusion

### 100–115: NI — A randomized field experiment in China

Use version 3 of the paper. It studies an Alibaba after-sales chat-support assistant that helps agents diagnose issues and propose solutions. Access was randomly assigned at agent level during a four-week intervention (January–February 2024) following a four-week pre-period. The sample contains 5,940 agents with tenure below one year. The authors estimate the effect of being assigned access and separately examine usage induced by assignment. This matters because agents may accept, revise, or ignore suggestions.

Teach **intention-to-treat** in words: compare the outcome among those assigned access with the outcome among those assigned no access, irrespective of whether the first group chooses to use the tool. Randomization makes the initial groups comparable in expectation; implementation, spillovers, attrition, and outcome measurement still matter. The actual-use effect is a different estimand. Comparing users with non-users naively reintroduces selection. NI uses assignment as an instrument for use, under additional assumptions. A formal instrumental-variables derivation is not required for this course session.

The paper finds improvements in service speed and subjective quality on average, but no statistically significant average effect on the measure of objective resolution (a customer returning with the same issue within three days). Lower initial performers have larger gains on important outcomes; top performers in this junior sample experience quality deterioration. Do not equate no significant average effect with proof of a zero effect. Do not equate customer satisfaction with a complete objective quality measure, or imply that a three-day retrial captures every relevant quality problem.

If you want one concrete empirical comparison without putting another table of numbers on the slide, point students to the quality discussion on pp. 20–21 of version 3: its assigned-access effects on customer ratings are positive for the lowest initial quintile and negative for the highest; repeated contacts increase for the highest group. The authors' workflow-disruption interpretation is a mechanism consistent with their evidence, not a universal law of AI. The formal tables remain optional for instructor use.

Ask: if a manager measured performance solely through average chat duration, might the manager conclude that the tool succeeded even for workers whose service quality deteriorated? This connects to Week 01's distinction between the objective and an intermediate indicator, and foreshadows Week 08's administration discussion.

### 115–125: Comparative reading — BLR versus NI

| Dimension | BLR | NI |
|---|---|---|
| Research design | Staggered deployment in an operating workplace | Random assignment of access in a field experiment |
| Setting | Technical support for business customers, predominantly Philippine agents | Chinese platform after-sales services, relatively junior agents |
| Central outcomes | Issues resolved per hour, related outcomes and quality | Issue identification, duration, ratings, and retrials |
| Important heterogeneity | Larger gains among less experienced/lower-skilled agents | Larger gains on important outcomes for lower initial performers; top performers can lose quality |

The question is not which paper is "better" in every respect. Random assignment strengthens a specific identification claim, but neither design alone establishes the result elsewhere. Do not average the studies into a common coefficient: different tasks, populations, outcomes, access arrangements, and treatment estimands. Compare mechanisms and boundaries instead.

**Independent investigative question, briefly discuss:** A smaller exporter with fragmented records and limited managerial capacity wants to transfer the result. What would have to be true? It needs compatible tasks, a workable tool, comparable quality, complementary inputs, and demand for additional output. A credible local causal effect does not supply those missing conditions.

### 125–135: WB26 and the adoption margin

The chapter reports rising AI adoption by firms and individuals in East Asia and Pacific but lower prevalence than in advanced economies. Demand for AI skills is often bundled with complementary analytical and interpersonal capabilities. For most economies the immediate opportunity is adoption and adaptation rather than frontier advancement. Reliable infrastructure and skills are important enabling conditions.

**Engage directly with Figure 2.5 (p. 62).**
Compare firm adoption and reported barriers in
Thailand and the United States.

Ask students:

1. Why might an individual employee use AI without
   the firm having integrated AI into production?
2. Do reported barriers establish which constraint
   actually binds?
3. Would lowering the price of AI necessarily
   generate wider productive adoption?

Distinguish reported perceptions from causal evidence.
Firms' responses identify candidate explanations,
but do not establish the productivity effect of
removing any particular barrier.

Figure 2.6 (p. 63) provides a historical comparison:
predictive AI adoption has been greater among larger,
younger, and technologically more capable firms.
This is evidence of uneven diffusion, not by itself
evidence of what caused that unevenness.

Revisit the W01 causal chain using the added learning-and-diffusion frame. Ask what a public agency could measure to distinguish additional productive adoption from programme uptake: comparable untreated firms, output and service quality, distribution of gains, and cost. An agency rewarded for uptake may overstate success. This anticipates W07–08.

These observations establish the empirical problem
that Week 05's analytical instruments will help
students investigate.


Ask why identical gains among adopting firms can coexist with widening differences between national productivity levels. If high-productivity economies have broader output coverage or better complementary capabilities, they may realize a larger proportional aggregate gain even when the technological potential is the same. If poorer economies instead realize larger proportional gains, the relative gap can narrow. Do not assert a convergence or divergence forecast here; that requires baseline incomes, timing, adoption rates, and future dynamics. Week 05 introduces the explicit binding-constraints and catch-up analysis.

## 7. 135–165 minutes — Guided application

### 135–145: Independent conjecture and calculation

An export-support industry accounts for one quarter of an economy's comparable real output. Half of that industry's output comes from firms able to adopt AI. Suppose those firms produce 20% more output at fixed inputs; other firms' output is initially unchanged.

1. Is the economy-wide direct gain nearer 20% or 2%? Explain before calculating.
2. Calculate it. What if the capable output share doubles?
3. Explain two reasons why the calculation is not a causal national productivity estimate.

### 145–157: Compare in pairs

Students compare which denominator and which conditional assumptions they used. Ask each pair to identify one difference in their reasoning or one missing piece of evidence. No collective product or presentation required. Make clear that the industry share and firm-output share are nested, not independent percentages of the whole economy.

### 157–165: Instructor feedback

Initially affected output is one quarter of one half, i.e., one eighth of total baseline output. The direct gain is 0.25 × 0.5 × 0.20 = 2.5%. If the capable share within the industry rises from one half to all of its baseline output, the conditional gain becomes 5%. This is not a national empirical estimate; it stipulates the workplace effect and assumes comparable output and unchanged inputs, other firms, and prices. The arithmetic does not establish adoption's causal effect elsewhere or net domestic value added. If students identify additional imported AI costs, price or demand responses, heterogeneous effects, or displacement, acknowledge the mechanism. Do not ask them to calculate all these effects from absent data.

## 8. 165–180 minutes — Individual revision and intellectual closure

### 165–175: Independent revision

Return to the previous example. The additional firms reached when the capable share expands face harder tasks and gain only half as much as the first adopters. The first adopters' gain remains unchanged.

- Predict whether the earlier 5% extrapolation was too high or too low.
- Calculate the revised direct gain.
- Explain why this still does not establish sustained national growth. What evidence would change your conclusion?

### 175–178: Worked response

The first group contributes 2.5% of baseline output. The newly adopting group covers the other one eighth of baseline output and gains 10%, contributing 1.25%. The total is 3.75%, not 5%. More adoption raises the stipulated direct gain, but treating every firm as equally responsive overstates it here. An alternative outcome is possible if new adopters have greater scope for improvement; that is an empirical question.

A satisfactory synthesis: "The workplace evidence concerns a particular treatment in a particular setting. A direct aggregate gain also depends on how widely the technology is used and on whether new users obtain comparable gains. In this example the constant-effect extrapolation is too optimistic. The revised calculation is still conditional on unchanged inputs, demand, prices, and comparable output. To judge growth rather than a one-time level change, I need evidence on continued productivity improvement and diffusion."

### 178–180: Intellectual closure

Students can now identify the missing no-treatment comparison, explain selection and research design, use weighted aggregation, and distinguish a local treatment effect from a broader conditional gain. They have examined Philippine and Chinese evidence and independently revised an extrapolation under heterogeneous effects. The boundary remains explicit: none of these tools alone establishes national causal productivity, employment, or welfare effects. Next week investigates complementary capabilities and binding constraints.

## 9. Production and teaching checklist

- Protect the 25-minute assessment window. No new Week 04 tools should be required for the graded assessment.
- Do not release the confidential assessment candidate or answers with the public teaching deck. Prepare the reference sheet and student handout separately when the assessment is finalized.
- Use the published BLR article (15%, 5,172), NI version 3, and the October 2026 WB26 report. Avoid mixing estimates across versions or treating speed as a complete quality measure.
- No additional written work after class. The ordinary reading and individual preparation allowance applies; Week 05's existing team diagnosis milestone is the next collaborative task.
- Respond to the anonymous Week 03 check now. Use common assessed errors after marking to improve scaffolding before Week 09. Do not change announced weights or criteria.
- WB26 excerpt settled: printed pp. 55–56 and 58–63
  (8 pages). Use Figure 2.5 as the principal empirical
  comparison. Retain the 30-page weekly reading limit.
