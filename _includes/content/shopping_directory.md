{% for item in site.data.stores %}
  <div class="border rounded p-3 my-3">
    <a class="fs-4 fw-bold" href="{{ item.url }}" target="_blank" rel="nofollow noopener noreferrer">{{ item.title }}</a>
    <p class="mb">{{ item.description }}</p>
    <p class="mb-0"><i class="bi bi-tags pe-1"></i>{{ item.categories | join: ", "  }}</p>
    <p class="mb-0"><i class="bi bi-geo pe-1"></i>{{ item.country }}</p>
  </div>
{% endfor %}