---
layout: page
title: Shopping directory
subtitle: Discover upcoming events and gatherings
permalink: /shopping/directory
last_modified_at: 2026-12-10
category: shopping
---

{% contentfor header %}
  {% include helper_breadcrumbs.html %}
  {% include helper_page_header.html %}
{% endcontentfor %}

{% contentfor sidebar %}
  {% include pages_sidebar.html %}
{% endcontentfor %}

{% contentfor main %}
{% for item in site.data.stores %}
  <div class="border rounded p-3 my-3">
    <a class="fs-4 fw-bold" href="{{ item.url }}" target="_blank" rel="nofollow noopener noreferrer">{{ item.title }}</a>
    <p class="mb">{{ item.description }}</p>
    <p class="mb-0"><i class="bi bi-tags pe-1"></i>{{ item.categories | join: ", "  }}</p>
    <p class="mb-0"><i class="bi bi-geo pe-1"></i>{{ item.country }}</p>
  </div>
{% endfor %}
{% endcontentfor %}
