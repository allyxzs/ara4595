CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4595-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4595 demo
grafico:
	./bin/ara4595 grafico assets/grafico.svg
serve:
	./bin/ara4595 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4595 demo
	./bin/ara4595 grafico /tmp/ara4595-grafico.svg
	diff assets/grafico.svg /tmp/ara4595-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4595-bin
clean:
	rm -f bin/ara4595-bin
