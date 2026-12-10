---
layout: default
title: Shopping directory
permalink: /shopping/directory
---

<div class="row my-2">
  <div class="col-8">
  <h3>{{ page.title }}</h3>
  <h4 class="pb-4 text-dark-emphasis">A handpicked guide to independent shops and brands</h4>

  {% for item in site.data.stores %}
    <div class="border rounded p-3 my-3">
      <a class="fs-4 fw-bold" href="{{ item.url }}" target="_blank">{{ item.title }}</a>
      <p class="mb">{{ item.description }}</p>
      <p class="mb-0"><i class="bi bi-tags pe-1"></i>{{ item.categories | join: ", "  }}</p>
      <p class="mb-0"><i class="bi bi-geo pe-1"></i>{{ item.country }}</p>
    </div>
  {% endfor %}
  </div>
  <div class="col-4">
    <h6 class="text-uppercase border-bottom pb-3">Events</h6>
  </div>
</div>