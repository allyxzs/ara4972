CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4972-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4972 demo
grafico:
	./bin/ara4972 grafico assets/grafico.svg
serve:
	./bin/ara4972 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4972 demo
	./bin/ara4972 grafico /tmp/ara4972-grafico.svg
	diff assets/grafico.svg /tmp/ara4972-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4972-bin
clean:
	rm -f bin/ara4972-bin
