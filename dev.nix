{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Go
    go gopls delve

    # JavaScript / TypeScript
    bun
    nodejs_26

    # Python
    python3 uv

    # C dan tooling
    gcc gnumake cmake pkg-config
    gdb valgrind clang-tools      # clangd, clang-format

    # Telegram
    telegram-desktop

    # Neovim
    neovim
    ripgrep
    wl-clipboard

    claude-code
  ];

  # Docker
  virtualisation.docker.enable = true;
  users.users.bomanarakasura.extraGroups = [ "docker" ];

  # Membantu binary dari luar Nix (misalnya wheel Python) agar bisa jalan
  programs.nix-ld.enable = true;

  # uv memakai Python dari Nix, bukan mengunduh sendiri
  environment.variables.UV_PYTHON_DOWNLOADS = "never";
}
