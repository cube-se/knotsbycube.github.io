---
layout: cover
title: Canvas
lead: Fragments of moments, preserved through images
permalink: /canvas
category: Links
---

{% assign photo_files = site.static_files | where_exp: "file", "file.path contains '/assets/photos/'" | sort: 'date' | reverse %}
<div class="row g-4 mb-4">
  {% if photo_files.size > 0 %}
  {% for file in photo_files %}
  <div class="col-sm-6 mb-3 mb-sm-0">
    <div class="card">
      {% assign filename = file.path | split: "/" | last %}
      <img src="{{ file.path | relative_url }}" class="card-img-top" alt="...">
    </div>
  </div>
  {% endfor %}
{% endif %}
</div>