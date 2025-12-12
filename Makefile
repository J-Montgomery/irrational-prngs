SCENES = DefaultTemplate
MAIN_FILE = main.py
PRESENT_ARGS = --fps 60 --resolution 1920,1080 --quality m
MANIM_RENDER = manim-slides render $(PRESENT_ARGS)

.PHONY: all
all: $(SCENES)

% :
	$(MANIM_RENDER) $(MAIN_FILE) $@

.PHONY: slides
slides: all
	manim-slides present $(SCENES)

.PHONY: dependencies
dependencies:
	python3 -m pip install manim manim-slides manim-code-blocks networkx pyside6

.PHONY: clean
clean:
	rm -rf __pycache__ media slides