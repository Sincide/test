PREFIX?=$(HOME)

.PHONY: deps install uninstall link unlink reload check lint fmt

deps:
	./scripts/check-deps.sh

install:
	./install.sh

uninstall:
	./uninstall.sh

link:
	./scripts/stow.sh link

unlink:
	./scripts/stow.sh unlink

reload:
	systemctl --user restart quickshell.service

check:
	./scripts/check-deps.sh
	@[ -x "$$(command -v shellcheck)" ] && shellcheck scripts/*.sh || echo 'shellcheck missing'

lint: check

fmt:
	@[ -x "$$(command -v shfmt)" ] && shfmt -w scripts/*.sh || echo 'shfmt missing'
