---
layout: cover
title: Thoughts and practices
lead: A collection of personal writing on rope and Shibari, exploring a range of subjects from learning and practice to safety and reflection.
permalink: /thoughts_and_practices/
category: Links
last_modified_at: 2026-12-10
---

<ul class="list-unstyled">
  {% assign category_name = "Thoughts and practices" %}
  {% assign category_pages = site.pages | where: "category", category_name %}
  {% for category_page in category_pages %}
  <li>
    <a class="fs-5 fw-bolder" href="{{ category_page.url | relative_url }}">{{
      category_page.title | escape }}</a>
    <p class="lead">{{ category_page.summary }}</p>
  </li>
  {% endfor %}
</ul>
