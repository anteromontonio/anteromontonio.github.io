---
page_id: more
layout: page
permalink: /more/
title: Más
nav: true
nav_order: 6
dropdown: true # a navbar menu of these pages (_includes/header.liquid)
children:
  - title: Libros
    permalink: /books/
    description: Lo que estoy leyendo y lo que he leído.
---

{% for child in page.children %}
  {%- unless child.title == 'divider' %}
<p><a href="{{ child.permalink | relative_url }}">{{ child.title }}</a>: {{ child.description }}</p>
  {%- endunless %}
{%- endfor %}
