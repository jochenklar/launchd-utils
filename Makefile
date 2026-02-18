TARGETS := plist remove bootstrap bootout kickstart print

.PHONY: install clean list $(TARGETS)

install: plist bootstrap

clean: bootout remove

list:
	sudo launchctl list

$(TARGETS):
	sudo bin/ctl $@
