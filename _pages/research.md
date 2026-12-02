---
layout: page
title: Research
permalink: /research/
published: false  # parked for now; delete this line and restore the nav links to bring the page back
description: Joint design of AI model behavior and human–AI interaction, so that the combined decision system performs better than either alone.
---

A person working with an AI model is expected to decide better than either alone. In randomized trials with physicians and in a meta-analysis across domains, however, the combination has often done no better than the better of the two [[1](#ref-1), [2](#ref-2), [3](#ref-3)].

One plausible reason is that models and interaction are developed apart. Models are benchmarked for accuracy on fixed cases, whereas the person has to decide, case by case, whether to rely on the advice. I ask how model behavior and interaction should be designed jointly, so that the human–AI decision system performs better than either component alone.

## Measuring how AI systems respond to evidence
{: #measurement}

Standard evaluation does not show whether a model's recommendation depends on the relevant facts and changes when those facts change. Measuring this is a statistical problem: models answer differently from one run to the next, so I treat it as estimation with explicit uncertainty.

<div class="callout">
  <p class="eyebrow">An illustration</p>
  <p>A record shows a kidney function value (eGFR) of 20, low enough that the diabetes drug metformin is contraindicated. Reword the result, and the model should still say so. Change the value to 55, at which the drug is permitted, and it should withdraw the contraindication. Remove every renal measurement, and it should say that the information is insufficient. A model that passes only the first test gives the right answer without depending on the right fact.</p>
</div>

Published work so far tests the behavior of language models: a benchmark for factual edit propagation ([EditPropBench]({{ '/publications/' | relative_url }}#kruthof2026editpropbenchmeasuringfactualedit)) and a study of constraint adherence across multi-turn interaction, accepted at NeurIPS 2026 ([DriftBench]({{ '/publications/' | relative_url }}#kruthof2026driftbench)).

Two further questions belong to this theme. The first is evidence synthesis: how language models summarize a body of research, how they deal with findings that conflict, and which kinds of epistemic error arise when they are used to review scientific literature. The second is causal reasoning: how well language models reason about causal relationships in observational data, such as electronic health records.

## From model signals to expert decisions
{: #interaction}

A recommendation that ignores a fact it should depend on, or that hinges on a single value, is not visible in one answer or a confidence score. Which of these signals do experts act on, at what cost in effort, and when should a system advise, ask, or stay silent? I study these questions with domain experts, with decision quality and appropriate reliance as outcomes. The criterion is complementary performance, in which person and model together decide better than either alone.

Each theme informs the other: what experts can act on decides what the methods should estimate.

{% include current.html %}

## References
{: #references}

1. {: #ref-1} Goh et al., *JAMA Network Open*, 2024. [doi:10.1001/jamanetworkopen.2024.40969](https://doi.org/10.1001/jamanetworkopen.2024.40969)
2. {: #ref-2} Goh et al., *Nature Medicine*, 2025. [doi:10.1038/s41591-024-03456-y](https://doi.org/10.1038/s41591-024-03456-y)
3. {: #ref-3} Vaccaro et al., *Nature Human Behaviour*, 2024. [doi:10.1038/s41562-024-02024-1](https://doi.org/10.1038/s41562-024-02024-1)
