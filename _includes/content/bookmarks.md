{% for category in site.data.bookmarks %}
{% assign items = category[1] | sort_natural: "name" %}
<h1 class="fs-5 fw-bolder">{{ category[0] | capitalize }}</h1>
<ul>
{% for item in items %}
    <li>
      <a rel="nofollow" target="_blank" href="{{ item.link }}">{{ item.title }}</a>
    </li>
    <ul>
      <li>{{ item.description }}</li>
    </ul>
{% endfor %}
</ul>
{% endfor %}