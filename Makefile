.PHONY: run
run:
	jekyll serve --drafts --livereload --host

log: 
	git log -15 --pretty=format:"%s" | sed -E 's/^(refactor|feat|fix): //' |sed 's/^/- /'

clean:
	jekyll clean

publish:
	./scripts/publish.sh
