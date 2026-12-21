---
layout: cover
title: Events reports
permalink: /events/reports
lead: These are my personal reflections and thoughts after visiting rope events, workshops, and community gatherings.
category: Links
sidebar: true
relative_pages: true
---
<article>
  {% assign sorted_reports = site.data.reports | sort: "date" | reverse %}
  {% if sorted_reports.size > 0 %}
    <div class="row row-cols-1 row-cols-md-2 g-4">
      {% for report in sorted_reports %}
        <div class="col">
          <section class="card h-100">
            <div class="card-header d-flex justify-content-between align-items-start gap-3">
              <h2 class="h5 mb-0">{{ report.title | escape }}</h2>
              <span class="badge text-bg-primary flex-shrink-0">
                <i class="bi bi-star-fill me-1" aria-hidden="true"></i>{{ report.rating }}/5
              </span>
            </div>
            <div class="card-body">
              <p class="card-text text-body-secondary mb-2">
                <i class="bi bi-calendar3 me-1" aria-hidden="true"></i>
                <time datetime="{{ report.date | date_to_xmlschema }}">{{ report.date | date: "%B %d, %Y" }}</time>
              </p>
              <p class="card-text">{{ report.review | escape | newline_to_br }}</p>
            </div>
          </section>
        </div>
      {% endfor %}
    </div>
  {% else %}
    <div class="alert alert-info" role="status">No event reports have been added yet.</div>
  {% endif %}
</article>