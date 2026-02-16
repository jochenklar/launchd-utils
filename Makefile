TARGETS := plist remove bootstrap bootout kickstart print

.PHONY: install clean $(TARGETS)

install: plist bootstrap

clean: bootout remove

$(TARGETS):
	sudo bin/ctl $@
