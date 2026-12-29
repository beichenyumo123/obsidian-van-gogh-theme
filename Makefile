.PHONY: build watch help

build: ## Compile src/base.scss -> theme.css
	sass src/base.scss theme.css --no-source-map --no-charset

watch: ## Watch src/ and recompile theme.css on changes
	sass --watch src/base.scss:theme.css --no-source-map --no-charset

help: ## Display available Make targets
	@awk -F ':|##' '/^[^\t].+?:.*?##/ {printf "\033[36m%-18s\033[0m %s\n", $$1, $$NF}' $(MAKEFILE_LIST) | sort
