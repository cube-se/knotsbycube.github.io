---
layout: default
title: List all journal entries
short-title: journals
permalink: /journals/all
---

<div class="row my-2">
    <div class="col-8">
        <h3 class="mb-4">All journals</h3>
        <ul class="nav flex-column">
        {% assign posts = site.posts | where_exp: "post", "post.published != false" %}
        {% assign posts_by_year = site.posts | group_by_exp: "post", "post.date | date: '%Y'" %}
        
        {% for year in posts_by_year %}
            <h5 class="">{{ year.name }}</h5>
            {% assign posts_by_month = year.items | group_by_exp: "post", "post.date | date: '%m'" %}
            {% for month in posts_by_month %}
                <h6 class="my-2">{{ month.items.first.date | date: "%B" }}</h6>
                    {% for post in month.items %}
                        <li class="nav-link">
                            <small>
                                {{ post.date | date: "%Y %m %d" }}
                            </small>
                            <a href="{{ post.url | relative_url }}">
                                {{ post.title }}
                            </a>
                        </li>
                    {% endfor %}
                {% endfor %}
        {% endfor %}
        </ul>
    </div>
    <div class="col-4">
        {% include journal_sidebar.html %}
    </div>    
</div>