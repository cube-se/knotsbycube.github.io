---
layout: cover
title: Learning from books
lead: Books are amazing learning companions and easy to bring along on your travels. These are handpicked books that I find useful and love.
permalink: /learning/books
last_modified_at: 2026-12-10
markdown: learning_books.md
---

<div class="row">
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
            rel="noopener nofollow">
            Read more
          </a>
        {% endif %}
      </div>
    </article>
  </div>
{% endfor %}
</div>
