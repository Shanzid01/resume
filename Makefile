TYPST ?= typst
FLAGS := --font-path fonts --ignore-system-fonts
OUT   := dist/Shanzid-Shaiham-Resume.pdf

.PHONY: pdf png watch clean

pdf:
	@mkdir -p dist
	$(TYPST) compile $(FLAGS) resume.typ $(OUT)

png:
	@mkdir -p dist
	$(TYPST) compile $(FLAGS) --format png --ppi 150 resume.typ "dist/preview-{p}.png"

watch:
	@mkdir -p dist
	$(TYPST) watch $(FLAGS) resume.typ $(OUT)

clean:
	rm -rf dist
