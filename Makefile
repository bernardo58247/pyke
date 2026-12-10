PREFIX = /usr/local
BINDIR = $(PREFIX)/bin
INSTALL = install
build:
	rm -rf bin/*
	spinel src/main.rb -o bin/pyke

clean:
	rm -rf bin/*

install:
	$(INSTALL) -Dm755 bin/pyke $(DESTDIR)$(BINDIR)/pyke
