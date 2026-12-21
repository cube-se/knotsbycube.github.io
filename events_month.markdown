---
layout: cover
title: Events this month
permalink: /events/calendar
subtitle: Discover upcoming events and gatherings.
lead: Discover the world of Shibari through events, workshops, gatherings and community meetups. Whether you're just starting your journey or have years of experience with rope, there's always something new to explore, learn and experience. 
category: Links
sidebar: true
relative_pages: true
---
<div>
{% assign current_month = site.time | date: "%Y-%m" %}
<h1 class="fs-1 pb-3">{{ site.time | date: "%B %Y" }}</h1>
{% assign sorted_events = site.data.events | sort: "date" %}
{% assign events_found = false %}

{% for event in sorted_events %}
  {% assign event_month = event.date | date: "%Y-%m" %}
  {% if event_month == current_month %}
    {% assign events_found = true %}
    <div class="border border-dark-subtle rounded p-3 my-3">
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
  {% endif %}
{% endfor %}

{% unless events_found %}
  <p>No events are listed for this month.</p>
{% endunless %}
</div>