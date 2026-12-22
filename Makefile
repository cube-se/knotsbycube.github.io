JEKYLL ?= bundle exec jekyll
HOST ?= 0.0.0.0

.PHONY: run clean log publish

run:
	$(JEKYLL) serve --drafts --livereload --host $(HOST)

clean:
	$(JEKYLL) clean

log:
	git log -15 --format=%s | sed -E 's/^(refactor|feat|fix): //' | sed 's/^/- /'

publish:
	./scripts/publish.sh
