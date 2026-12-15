---
layout: cover
title: Events directory
permalink: /events/directory
subtitle: Discover upcoming events and gatherings.
lead: Discover the world of Shibari through events, workshops, gatherings and community meetups. Whether you're just starting your journey or have years of experience with rope, there's always something new to explore, learn and experience. 
category: Events
---

{% for event in site.data.events %}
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
