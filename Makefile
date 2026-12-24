SOURCES=$(shell find sources -name '*.glif' -o -name '*.plist' -o -name '*.fea' -o -name 'config.yaml')

help:
	@echo "make build  builds the fonts into fonts/"
	@echo "make test   checks them with fontspector's Google Fonts profile"

build: build.stamp

venv/touchfile: requirements.txt
	test -d venv || python3 -m venv venv
	. venv/bin/activate; pip install -Ur requirements.txt
	touch venv/touchfile

build.stamp: venv/touchfile $(SOURCES)
	rm -rf fonts
	. venv/bin/activate; gftools builder sources/config.yaml && touch build.stamp

test: build.stamp
	mkdir -p out/fontspector
	fontspector --profile googlefonts -l warn --full-lists --succinct --html out/fontspector/report.html --ghmarkdown out/fontspector/report.md fonts/ttf/*.ttf

clean:
	rm -rf venv out build.stamp
