{
  pkgs,
  config,
  ...
}: {
  imports = [
    ../../modules
  ];

  config = {
    networking.hostName = "nixos";
    environment.systemPackages = with pkgs; [
      brightnessctl
    ];
    modules = {
      gnome.enable = true;
      git.enable = true;
      vscode.enable = true;
      flatpak.enable = true;
      discord.enable = true;
      niri.enable = true;
      gcc.enable = true;
      nodejs.enable = true;
      cloudflared.enable = true;
      tailscale.enable = true;
      rustdesk.enable = true;
      python.enable = true;
      zsh.enable = true;
      zoxide.enable = true;
      mullvad.enable = false;
      copilot-cli.enable = true;
      dotnet.enable = true;
      stremio.enable = true;
      obsidian.enable = true;
      typst.enable = true;
      latex.enable = true;
      power.enable = true;
      antigravity-cli.enable = true;
    };
  };
}
