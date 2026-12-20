NAME          := h42n42
CONF          := $(NAME).conf.in

# DEBUG=yes: dune "dev" profile (warnings are errors).
# DEBUG=no : dune "release" profile.
DEBUG         ?= yes
ifneq ($(DEBUG),yes)
  DUNE_OPTIONS := --profile release
endif

DUNE          := dune
OCSIGENSERVER := ocsigenserver

# Everything the dune build reads. The src directory itself is listed so
# that adding or removing a file in src/ triggers a rebuild.
SRCS          := src $(wildcard src/*.eliom src/*.eliomi)
BUILD_FILES   := dune-project dune src/dune tools/dune $(wildcard tools/*.ml)

# Build products
STAMP         := _build/.$(NAME).stamp
CLIENT_JS     := _build/default/client/$(NAME).bc.js
STATIC_JS     := static/$(NAME).js

# Directories used by the server at runtime (see $(CONF))
RUNTIME_DIRS  := local/var/log/$(NAME) local/var/data/$(NAME) local/var/run

all: $(STATIC_JS) | $(RUNTIME_DIRS)

# One dune call builds the server library (_build/default/src/$(NAME).cma)
# and the client program; it only runs when a source file has changed.
$(STAMP): $(SRCS) $(BUILD_FILES)
	$(DUNE) build $(DUNE_OPTIONS) @$(NAME)
	@touch $@

$(STATIC_JS): $(STAMP)
	cp -f $(CLIENT_JS) $@

$(RUNTIME_DIRS):
	mkdir -p $@

run: all
	$(OCSIGENSERVER) -c $(CONF)

clean:
	$(DUNE) clean

fclean: clean
	rm -f $(STATIC_JS)
	rm -rf local

re: fclean
	$(MAKE) --no-print-directory all

.PHONY: all run clean fclean re
