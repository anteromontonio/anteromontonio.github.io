---
page_id: publications
layout: page
permalink: /publications/
title: Publicaciones
description: Todas mis publicaciones agrupadas por tipo y listadas en orden cronológico inverso.
nav: true
nav_order: 2
tabs: true
---
{% assign hidden_preprints = 1 %} 

{% capture papers_count %}
  {% bibliography_count -f website --query @article %}
{% endcapture %}

{% capture preprints_count %}
  {% bibliography_count -f website --query @unpublished %}
{% endcapture %}

{% assign total_preprints = preprints_count | plus: hidden_preprints %}

Si no tienes acceso a alguna de ellas, no dudes en [escribirme un correo](mailto:antonio.montero@fmf.uni-lj.si). Alternativamente, los preprints en mi [página de autor en arXiv](https://arxiv.org/a/montero_a_1.html) son muy cercanos a la versión publicada. De lo contrario, no dudes en pedirle a tu bandada de cuervos favorita por ellas 😉.

Numeritos:

- Artículos de investigación publicados: {{ papers_count }}.
- Preprints bajo revisión: {{ total_preprints }}.


<!-- Bibsearch Feature -->

{% include bib_search.liquid %}


<!-- the full list, and the compact reference list (see _includes/bibliography_localized.liquid) -->
{% tabs publications %}

{% tab publications Detallada %}

<div class="publications">
{% include bibliography_localized.liquid %}
</div>

{% endtab %}

{% tab publications Compacta %}

<div class="publications-compact">
{% include bibliography_localized.liquid compact=true %}
</div>

{% endtab %}

{% endtabs %}
