CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3587-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3587 demo
grafico:
	./bin/ara3587 grafico assets/grafico.svg
serve:
	./bin/ara3587 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3587 demo
	./bin/ara3587 grafico /tmp/ara3587-grafico.svg
	diff assets/grafico.svg /tmp/ara3587-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3587-bin
clean:
	rm -f bin/ara3587-bin
