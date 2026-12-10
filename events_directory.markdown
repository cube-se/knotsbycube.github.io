---
layout: default
title: Events directory
permalink: /events/directory
subtitle: Building trust through conversation
---
<div class="row my-2">
  <div class="col-8">
    {% assign events = site.data.events | sort: "date" | reverse%}
    {% assign today = site.time | date: "%Y-%m-%d" %}

    <h3>{{ page.title }}</h3>
    <h4 class="pb-4 text-dark-emphasis">{{ page.subtitle }}</h4>

    {% for event in events %}
      {% assign event_date = event.date | date: "%Y-%m-%d" %}
      {% if event_date > today %}
        {% assign text_color = "text-body-color" %}
      {% else %}
        {% assign text_color = "text-secondary" %}
      {% endif %}
      <div class="border border-dark-subtle rounded p-3 my-3 {{ text_color }}">
        <span class="fs-5 fw-bold">{{ event.title }} — {{ event.location }} — {{ event.date | date: "%B %d, %Y" }}</span>
        <p>{{ event.description }}</p>
      </div>
    {% endfor %}
  </div>
  <div class="col-4">
    <h6 class="text-uppercase border-bottom pb-3">Events</h6>
  </div>
</div>
    