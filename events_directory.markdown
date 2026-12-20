---
layout: cover
title: Events directory
permalink: /events/directory
subtitle: Discover upcoming events and gatherings.
lead: Discover the world of Shibari through events, workshops, gatherings and community meetups. Whether you're just starting your journey or have years of experience with rope, there's always something new to explore, learn and experience. 
category: Links
sidebar: false
---

{% assign sorted_events = site.data.events | sort: "date" | reverse %}
{% assign previous_year = event.date | date: "%Y" %}
{% for event in sorted_events %}
  {% assign event_date = event.date | date: "%Y-%m-%d" %}
  {% assign event_year = event.date | date: "%Y" %}
  {% assign date_now = site.time | date: "%Y-%m-%d" %}
  {% if event_year != previous_year %}
  <div>
    <h1 class="fs-5 fw-bolder">{{ event_year }}</h1>
    <hr>
  </div>
    {% assign previous_year = event_year %}
  {% endif %}
  {% assign text_color = "" %}
  {% if event_date < date_now %}
    {% assign text_color = "text-secondary" %}
  {% endif %}
  <div class="border border-dark-subtle rounded p-3 my-3 {{ text_color }}">
    <h2 class="fs-5 fw-bold">{{ event.title }}</h2>
    <ul class="list-unstyled">
      <li><i class="bi bi-geo-alt pe-2" aria-hidden="true"></i>{{ event.location }}</li>
      <li><i class="bi bi-clock pe-2" aria-hidden="true"></i>{{ event.date | date: "%B %d, %Y" }}</li>
      <li>
        <i class="bi bi-globe pe-2" aria-hidden="true"></i>
        <a href="{{ event.url | escape }}" title="{{ event.title | escape }}" target="_blank" rel="nofollow noopener noreferrer">{{ event.url | escape }}</a>
      </li>
    </ul>
    <p class="mb-0">{{ event.description }}</p>
  </div>
{% endfor %}
