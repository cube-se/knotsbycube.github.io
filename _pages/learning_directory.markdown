---
layout: cover
title: Learning directory
lead: Videos and blogs dedicated to learning Shibari
permalink: /learning/directory
last_modified_at: 2026-12-10
sidebar: true
relative_pages: true
---
<article>
  {% for category in site.data.learning %}
  {% assign items = category[1] | sort_natural: "name" %}
  <h1 class="fs-4 mt-4 mb-3 fw-bolder">{{ category[0] | capitalize }}</h1>
  <div class="row g-4">
  {% for item in items %}
    <div class="col-sm-6 mb-3 mb-sm-0">
      <div class="card h-100">
      <div class="card-header">{{ category[0] | capitalize }}</div>
        <div class="card-body">
          <h6 class="card-title">{{ item.title }}</h6>
          <p class="card-text">{{ item.description }}</p>
        <a class="btn btn-sm btn-primary w-25" rel="nofollow" target="_blank" href="{{ item.link }}">Visit</a>
        </div>
      </div>
      </div>
  {% endfor %}
  </div>
  {% endfor %}
</article>