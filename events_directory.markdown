---
layout: default
title: Events directory
permalink: /events/directory
subtitle: Discover upcoming events and gatherings.
lead: Discover the world of Shibari through events, workshops, gatherings and community meetups. Whether you're just starting your journey or have years of experience with rope, there's always something new to explore, learn and experience. 
category: Events
---
<div class="row my-2">
  <div class="col-8">
    {% include helper_breadcrumbs.html %}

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
  </div>
</div>
    