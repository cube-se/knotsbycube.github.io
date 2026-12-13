---
layout: page
title: Shopping directory
subtitle: Discover upcoming events and gatherings
permalink: /shopping/directory
last_modified_at: 2026-12-10
---
{% include pages_variables.html %}
<div class="row my-2">
  <div class="col-8">
    <article>
      <header>
        {% include helper_breadcrumbs.html %}
        {% include helper_page_header.html %}
      </header>
      <section id="content">
        {% for item in site.data.stores %}
          <div class="border rounded p-3 my-3">
            <a class="fs-4 fw-bold" href="{{ item.url }}" target="_blank">{{ item.title }}</a>
            <p class="mb">{{ item.description }}</p>
            <p class="mb-0"><i class="bi bi-tags pe-1"></i>{{ item.categories | join: ", "  }}</p>
            <p class="mb-0"><i class="bi bi-geo pe-1"></i>{{ item.country }}</p>
          </div>
        {% endfor %}
      </section>
      <footer>
      </footer>
    </article>

  </div>
  <div class="col-4">
    <sidebar>
      {% include pages_sidebar.html %}
    </sidebar>
  </div>
</div>