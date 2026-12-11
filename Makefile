PREFIX = /usr/local
BINDIR = $(PREFIX)/bin

build:
	mkdir -p "bin/"
	spinel src/main.rb -o bin/pyke

clean:
	rm -rf bin/*

install: build
	mkdir -p $(DESTDIR)$(BINDIR)
	install -m755 bin/pyke $(DESTDIR)$(BINDIR)/pyke

test:
	ruby -c src/main.rb
