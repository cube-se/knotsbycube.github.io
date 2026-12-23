---
layout: cover
title: Writings
subtitle: Thoghts and perspectives
lead: >-
  A collection of thoughts, reflections, experiences, and ideas. Some are carefully considered, others are simply words that needed somewhere to land. These writings explore the things that interest me, challenge me, inspire me, and make me think. Personal fragments of a journey, shared in words.
permalink: /writings/
category: Links
last_modified_at: 2026-12-10
---
<article>
  {% assign posts = site.posts | where_exp: "post", "post.published != false" %}
  {% assign posts_by_year = site.posts | group_by_exp: "post", "post.date | date: '%Y'" %}
  {% for year in posts_by_year %}
    <h5 class="ps-2">{{ year.name }}</h5>
    {% assign posts_by_month = year.items | group_by_exp: "post", "post.date | date: '%m'" %}
    {% for month in posts_by_month %}
      <h6 class="ps-4">{{ month.items.first.date | date: "%B" }}</h6>
      {% for post in month.items %}
        <li class="nav-link ps-5">
          <small class="me-2">
            {{ post.date | date: "%d" }}
          </small>
          <a href="{{ post.url | relative_url }}">
            {{ post.title }}
          </a>
        </li>
      {% endfor %}
    {% endfor %}
  {% endfor %}
</article>