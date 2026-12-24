.PHONY: switch install update clean

switch:
	home-manager switch --flake .#dychen

install:
	NIX_CONFIG="experimental-features = nix-command flakes" \
		nix run home-manager/release-25.05 -- switch -b backup --flake .#dychen
	exec zsh -l

update:
	nix flake update

clean:
	nix-collect-garbage -d

