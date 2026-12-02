---
layout: page
permalink: /publications/
title: Publications
description: Papers, preprints, and working papers.
years: [2026, 2025, 2023]
nav: true
wide: true
intro: split
---

<div class="pubs">
{%- for y in page.years %}
<section class="band" aria-labelledby="year-{{ y }}">
<div class="band__margin">
<h2 class="band__label band__label--year" id="year-{{ y }}">{{ y }}</h2>
</div>
<div class="pubs__entries">
{% bibliography -f papers -q @*[year={{y}}]* %}
</div>
</section>
{%- endfor %}
</div>
