{
  pkgs,
  lib,
  config,
  ...
}:

{
  # ── Rust toolchain ────────────────────────────────────────────────────────
  languages.rust = {
    enable = true;
    channel = "nightly";
    version = "2026-04-16"; # nightly 1.95 released at 2026-04-16
    components = [
      "rustc"
      "cargo"
      "clippy"
      "rustfmt"
      "rust-analyzer"
    ];
    targets = [
      "riscv32imc-unknown-none-elf"
    ];
  };

  # To autogenerate a ´.devcontainer.json´ file from the devenv.nix
  # (will only work if your USB port is available in the container)
  # devcontainer.enable = true;

  # ── Packages ──────────────────────────────────────────────────────────────
  packages = with pkgs; [
    # Core
    just
    pkg-config
    gcc
    clang
    lld

    laze
    espup
    espflash
    cargo-generate
    probe-rs-tools
  ];

  # ── Environment variables ─────────────────────────────────────────────────
  env = {
    PKG_CONFIG_PATH = "${pkgs.openssl.dev}/lib/pkgconfig";
    OPENSSL_DIR = "${pkgs.openssl.dev}";
    OPENSSL_LIB_DIR = "${pkgs.openssl.out}/lib";
    OPENSSL_INCLUDE_DIR = "${pkgs.openssl.dev}/include";
    DEVENV_TUI = "0";
  };

  enterShell = ''
    laze build install-toolchain


    echo "Ariel-OS Development-Environment ready!"
    echo "To create a new Project, run:"
    echo "   cargo generate --git https://github.com/ariel-os/ariel-os-template --name <new-project-name>"
  '';

  # ── Git hooks ─────────────────────────────────────────────────────────────
  git-hooks.hooks = {
    rustfmt.enable = true;
    clippy = {
      enable = true;
      settings.denyWarnings = true;
    };
    nixfmt-rfc-style.enable = true;
    check-merge-conflicts.enable = true;
    check-toml.enable = true;
    end-of-file-fixer.enable = true;
    trim-trailing-whitespace.enable = true;
  };
}
