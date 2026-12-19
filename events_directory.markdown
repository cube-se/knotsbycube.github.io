---
layout: cover
title: Events directory
permalink: /events/directory
subtitle: Discover upcoming events and gatherings.
lead: Discover the world of Shibari through events, workshops, gatherings and community meetups. Whether you're just starting your journey or have years of experience with rope, there's always something new to explore, learn and experience. 
category: Links
---

{% assign sorted_events = site.data.events | sort: "date" | reverse %}
{% for event in sorted_events %}
  {% assign event_date = event.date | date: "%Y-%m-%d" %}
  {% assign date_now = site.time | date: "%Y-%m-%d" %}

  {% if event_date > date_now %}
   <div class="border border-dark-subtle rounded p-3 my-3">
    <h1 class="fs-5 fw-bold">{{ event.title }}</h1>
    <ul class="list-unstyled">
      <li>
        <span><i class="bi bi-geo-alt pe-2" aria-hidden="true"></i>{{ event.location }}</span>
      </li>
      <li>
        <span><i class="bi bi-clock pe-2" aria-hidden="true"></i>{{ event.date | date: "%B %d, %Y" }}</span>
      </li>
      <li>
      <span><i class="bi bi-globe pe-2" aria-hidden="true"></i><a href="{{ event.url | escape }}" title="{{ event.title | escape }}" target="_blank" rel="nofollow noopener noreferrer" aria-label="{{ event.title | escape }}">{{ event.url | escape }}</a></span>
      </li>
    </ul>
    <p>{{ event.description }}</p> 
  </div>
  {% else %}
   <div class="border border-dark-subtle rounded p-3 my-3">
    <h1 class="fs-5 fw-bold text-secondary">{{ event.title }}</h1>
    <ul class="list-unstyled text-secondary">
      <li>
        <span><i class="bi bi-geo-alt pe-2" aria-hidden="true"></i>{{ event.location }}</span>
      </li>
      <li>
        <span><i class="bi bi-clock pe-2" aria-hidden="true"></i>{{ event.date | date: "%B %d, %Y" }}</span>
      </li>
      <li>
      <span><i class="bi bi-globe pe-2" aria-hidden="true"></i><a href="{{ event.url | escape }}" title="{{ event.title | escape }}" target="_blank" rel="nofollow noopener noreferrer" aria-label="{{ event.title | escape }}" class="text-secondary">{{ event.url | escape }}</a></span>
      </li>
    </ul>
    <p class="text-secondary">{{ event.description }}</p> 
  </div>
  {% endif %}
{% endfor %}
