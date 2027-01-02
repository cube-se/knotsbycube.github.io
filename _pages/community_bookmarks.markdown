---
layout: page
title: Bookmarks
subtitle: Resources online
summary: A handpicked collection of online community resources, gathered to help you discover useful places, people, and information across the rope community.
category: Community
permalink: /community/bookmarks
last_modified_at: 2027-01-02
---

{% contentfor header %}
  {% include helper_breadcrumbs.html %}
  {% include helper_page_header.html %}
{% endcontentfor %}

{% contentfor sidebar %}
  {% include pages_sidebar.html %}
{% endcontentfor %}

{% contentfor main %}
<article id="community-bookmarks">
  {% for category in site.data.bookmarks %}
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
{% endcontentfor %}
