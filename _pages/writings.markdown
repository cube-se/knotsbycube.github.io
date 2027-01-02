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
<article id="writings-archive">
  {% assign posts = site.posts | where_exp: "post", "post.published != false" %}
  {% assign posts_by_year = site.posts | group_by_exp: "post", "post.date | date: '%Y'" %}
  {% for year in posts_by_year %}
    <h1 class="pt-4 fs-2 text-primary-emphasis">{{ year.name }}</h1>
    {% assign posts_by_month = year.items | group_by_exp: "post", "post.date | date: '%m'" %}
    {% for month in posts_by_month %}
      <h1 class="ps-2 fs-3 text-success-emphasis">{{ month.items.first.date | date: "%B" }}</h1>
      {% for post in month.items %}
        <div class="d-flex align-items-center nav-link ps-5">
          <span class="fs-3 text-muted me-2">
            {{ post.date | date: "%d" }}
          </span>
          <a href="{{ post.url | relative_url }}">
            {{ post.title }}
          </a>
        </div>
      {% endfor %}
    {% endfor %}
  {% endfor %}
</article>
