{ ... }: {
  # Wraps `nix develop` / `nix shell` / `nix-shell` to keep fish
  programs.nix-your-shell = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.fish = {
    enable = true;
    shellAliases = {
      # External tools
      cl = "claude";
      c = "bat";
      l = "eza -l";
      ll = "eza -la";
      lf = "lfcd";
      f = "fastfetch";
      b = "btop";
      nt = "nix-tree";
      tl = "trash-list";
      te = "trash-empty";
      p = "ps aux | rg -v '(ps aux|rg -)' | rg -i";

      # Openssl
      openssl_chain = "openssl crl2pkcs7 -nocrl -certfile /dev/stdin | openssl pkcs7 -print_certs -text -noout"; # To be piped (ex: cat)
      openssl_connect = "openssl s_client -showcerts -connect"; # ip:port

      # GNU tools
      d = "du -haxd1 . | sort -h";
      e = "$EDITOR";
      se = "sudoedit";
      tarc = "tar -czf";
      tarx = "tar -xf";
      lsofd = "lsof +D"; # Recursive lookup
      df = "df -Th";
    };
    functions = {
      ns = ''
        # Shell with nixpkgs packages (ex: ns python3 jq)
        set -l pkgs
        for p in $argv
          set -a pkgs nixpkgs#$p
        end
        NIXPKGS_ALLOW_UNFREE=1 nix shell --impure -s NIX_SHELL $argv[1] $pkgs
      '';
      nd = ''
        # Diff current system against a previous generation (default: 1 back, 2 = 2 back, ...)
        set -l gen 2
        if set -q argv[1]
          set gen (math $argv[1] + 1)
        end
        nix store diff-closures (ls -t1d /nix/var/nix/profiles/system-*-link | head -$gen | tail -1) /run/current-system
      '';
      x = ''
        # Extract archives into the current directory (ex: x a.zip b.tar.gz)
        if not set -q argv[1]
          echo "usage: x <archive>..." >&2
          return 2
        end
        set -l ret 0
        for f in $argv
          if not test -f "$f"
            echo "x: $f: no such file" >&2
            set ret 1
            continue
          end
          # Tarballs, compressed or not (tar detects the compression)
          if tar -tf $f 2>/dev/null | read -l first
            tar -xf $f
            or set ret 1
            continue
          end
          # Check the content for the rest
          switch (file -b --mime-type -- $f)
            case 'application/*rar*'
              unrar x -- $f
            # Single compressed files (original is kept)
            case 'application/*gzip'
              gzip -dk -- $f
            case 'application/*bzip2'
              bzip2 -dk -- $f
            case application/x-xz application/x-lzma
              xz -dk -- $f
            case 'application/*zstd'
              zstd -d -- $f
            # zip, 7z, iso, cab, rpm, jar, ... (fails if not an archive)
            case '*'
              7z x -- $f
          end
          or set ret 1
        end
        return $ret
      '';
      lfcd = ''
        # Terminal file manager (changing directory on exit)
        # `command` is needed in case `lfcd` is aliased to `lf`.
        # Quotes will cause `cd` to not change directory if `lf` prints nothing to stdout due to an error.
        cd "$(command lf -print-last-dir $argv)"
      '';
    };
    shellInit = ''
      fish_config theme choose catppuccin-mocha --color-theme=dark
      # Marks shells started by ns for use in the prompt
      if set -q NIX_SHELL
        set -gx SHELL_PROMPT_SUFFIX (set_color yellow)"[$NIX_SHELL] "(set_color normal)
      end
    '';
  };
}
