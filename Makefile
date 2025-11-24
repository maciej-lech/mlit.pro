.PHONY: help server build clean deploy

help:
	@echo "Available targets:"
	@echo "  server  - Start Hugo development server"
	@echo "  build   - Build the Hugo site for production"
	@echo "  clean   - Remove generated files"
	@echo "  deploy  - Build and deploy the site"

server:
	hugo server

build:
	hugo --minify

clean:
	rm -rf public/ resources/_gen/

deploy: clean build
	npx wrangler pages deploy public --project-name=mlit-pro
