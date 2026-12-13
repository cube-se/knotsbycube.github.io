.PHONY: run
run:
	jekyll serve --drafts --livereload --host

clean:
	jekyll clean

publish:
	./scripts/publish.sh
