# Copyright (C) 2026 Bob Rosbag <mail@bobrosbag.nl>
# SPDX-License-Identifier: GPL-3.0-or-later
#
# pipewire-alsa-switch - install targets
#
#   make install     install the scripts, the desktop entries and the ALSA
#                    configuration
#   make uninstall   remove them
#   make check       syntax check of the scripts (sh -n)
#
# Variables: PREFIX (default /usr/local), SYSCONFDIR (default /etc: ALSA
# reads /etc/alsa/conf.d whatever PREFIX is), DESTDIR (staged installs).

PREFIX     ?= /usr/local
BINDIR     ?= $(PREFIX)/bin
APPDIR     ?= $(PREFIX)/share/applications
SYSCONFDIR ?= /etc
ALSACONFDIR ?= $(SYSCONFDIR)/alsa/conf.d

INSTALL ?= install

SCRIPTS = switch2alsa switch2alsa-persistent switch2pipewire \
          switch2pipewire-persistent pipewire-restart
DESKTOP = $(addprefix applications/,$(addsuffix .desktop,$(SCRIPTS)))
ALSACONF = 99z-devjam-alsa-only.conf

.PHONY: all install uninstall check

all:
	@:

install:
	$(INSTALL) -d $(DESTDIR)$(BINDIR) $(DESTDIR)$(APPDIR) $(DESTDIR)$(ALSACONFDIR)
	$(INSTALL) -m 0755 $(SCRIPTS) $(DESTDIR)$(BINDIR)/
	$(INSTALL) -m 0644 $(DESKTOP) $(DESTDIR)$(APPDIR)/
	$(INSTALL) -m 0644 $(ALSACONF) $(DESTDIR)$(ALSACONFDIR)/

uninstall:
	rm -f $(addprefix $(DESTDIR)$(BINDIR)/,$(SCRIPTS))
	rm -f $(addprefix $(DESTDIR)$(APPDIR)/,$(notdir $(DESKTOP)))
	rm -f $(DESTDIR)$(ALSACONFDIR)/$(ALSACONF)

check:
	for s in $(SCRIPTS); do sh -n $$s || exit 1; done
