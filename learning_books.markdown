---
layout: page
title: Learning from books
subtitle: Books are amazing
permalink: /learning/books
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
        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
          {% for book in site.data.books %}
            <div class="col">
              <article class="card h-100">
                <img src="/assets/img/{{book.img}}" class="card-img-top" alt="{{ book.title }}">
                <div class="card-body">
                  <h5 class="card-title">{{ book.title }}</h5>
                  <p class="small text-body-secondary">
                    {{ book.author }} · {{ book.year }}
                  </p>
                  <p class="card-text">
                    {{ book.description }}
                  </p>
                  </div>
                  <div class="card-footer text-body-secondary">
                  {% if book.url %}
                    <a href="{{ book.url }}"
                      class="card-link"
                      target="_blank"
                      rel="noopener">
                      Read more
                    </a>
                  {% endif %}
                </div>
              </article>
            </div>
          {% endfor %}
        </div>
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