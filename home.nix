{ config, pkgs, inputs, ...}:

{
	imports = [
		inputs.noctalia.homeModules.default
	];	

	home.username = "lucius";
	home.homeDirectory = "/home/lucius";
	home.stateVersion = "25.11";
	
	programs.bash = {
		enable = true;
		shellAliases = {
			btw = "echo I use NixOS btw!";
			nrs = "sudo nixos-rebuild switch";
			ssm = "sudo systemctl start mysql";
			stm = "sudo systemctl stop mysql";
			std = "sudo systemctl stop docker";
            ssd = "sudo systemctl start dokcer";
            nigga = "sudo nixos-rebuild switch --flake .#i-use-nixos-btw";
		};

		initExtra = ''
			export PS1='\[\e[38;5;34m\]\u\[\e[0m\] \[\e[38;5;34m\]use Nixos btw!\[\e[0m\] \[\e[38;5;33m\]\w\[\e[0m\] \\$ '
		'';
	};

	
	home.packages = with pkgs; [
		btop
        postman
        nodejs
		go
        gopls
        go-migrate
        cacert
        delve
        gotools
        golangci-lint
		fastfetch
		android-studio
		brave

        neovim
		ripgrep
		fd
        fzf

        unzip
        gzip
        gnumake
        python3
        tree-sitter
        lua-language-server
        stylua
        lazygit
        nerd-fonts.jetbrains-mono
		fuzzel
		swaybg
		xwayland-satellite
	];

    home.sessionVariables = {
      SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"; 
      NIX_SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"; 
    };

	programs.noctalia-shell = {
		enable = true;
	};

	programs.alacritty = {
		enable = true;
		settings = {
			window.opacity = 0.8;
		};
	};

	programs.vscode = {
		enable = true;
		package = pkgs.vscode-fhs;
	};

	programs.git = {
		enable = true;
		settings = {
			user = {
				name = "fzndps";	
				email = "fizonenda18@gmail.com";
			};
			credential.helper = "store";
		};
	};
}
