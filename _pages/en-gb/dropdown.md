---
page_id: more
layout: page
permalink: /more/
title: More
nav: true
nav_order: 6
dropdown: true # a navbar menu of these pages (_includes/header.liquid)
children:
  - title: Books
    permalink: /books/
    description: What I am reading and have read.
---

{% for child in page.children %}
  {%- unless child.title == 'divider' %}
<p><a href="{{ child.permalink | relative_url }}">{{ child.title }}</a>: {{ child.description }}</p>
  {%- endunless %}
{%- endfor %}
