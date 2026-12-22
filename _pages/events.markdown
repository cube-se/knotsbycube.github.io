---
layout: cover
title: Events
category: Links
permalink: /events/
lead: Events bring together people with different levels of experience, interests, and backgrounds to explore rope, exchange knowledge, share techniques, and develop their craft.
last_modified_at: 2026-12-10
---
<div class="row row-cols-1 row-cols-md-2 g-2">
  {% assign category_pages = site.pages | where: "category", "Events" %}
  {% for page in category_pages %}
   <div class="col">
    <div class="card bg-body-tertiary">
      <div class="card-body">
        <h5 class="card-title">{{ page.title | capitalize }}</h5>
        <h6 class="card-subtitle mb-2 text-body-secondary">{{ page.subtitle }}</h6>
        <p class="card-text">{{ page.lead }}</p>
        <a href="{{ page.permalink }}" class="card-link text-decoration-none">Read more ...</a>
      </div>
    </div>
  </div>
  {% endfor %}
</div>