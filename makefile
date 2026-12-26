.PHONY: rebuild test

test:
	nixos-rebuild test --flake . --sudo

switch:
	nixos-rebuild switch --flake . --sudo
