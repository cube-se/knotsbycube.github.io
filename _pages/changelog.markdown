---
layout: cover
title: Changelog
lead: A chronological record of changes, updates, and improvements.
permalink: /changelog/
category: Links
last_modified_at: 2026-12-10
---
<div>
  {% for version in site.data.changelog %}
    <h1 class="fs-4 fw-bold">
      {{ version.version }}
      {% if version.date %} — {{ version.date }}{% endif %}
    </h1>

    {% for section in version.sections %}
      <h1 class="fs-5 fw-bold">{{ section[0] }}</h1>
      <ul class="">
        {% for item in section[1] %}
          <li>{{ item }}</li>
        {% endfor %}
      </ul>
    {% endfor %}
  {% endfor %}
</div>