.PHONY: epub read clean words

WORDS_FILES = $(wildcard manuscripts/$(PIECE)/*.md ignore/manuscripts/$(PIECE)/*.md)

# Build build/<PIECE>.epub from manuscripts/<PIECE>/metadata.yaml and its .md files.
# Usage: make epub PIECE=example
epub:
	@test -n "$(PIECE)" || { echo "usage: make epub PIECE=<folder under manuscripts/>"; exit 1; }
	mkdir -p build
	pandoc manuscripts/$(PIECE)/metadata.yaml manuscripts/$(PIECE)/*.md --split-level=1 -o build/$(PIECE).epub

# Open build/<PIECE>.epub in the default ebook app. Run make epub first if you've edited anything.
# Usage: make read PIECE=example
read:
	open build/$(PIECE).epub

# Delete the build/ folder.
# Usage: make clean
clean:
	rm -rf build

# Count words in each .md file of a piece, plus a total.
# Looks in both manuscripts/<PIECE>/ and ignore/manuscripts/<PIECE>/.
# Usage: make words PIECE=wittgenstein-nephew
words:
	@test -n "$(PIECE)" || { echo "usage: make words PIECE=<folder under manuscripts/ or ignore/manuscripts/>"; exit 1; }
	@test -n "$(WORDS_FILES)" || { echo "no .md files found for $(PIECE)"; exit 1; }
	@wc -w $(WORDS_FILES)
