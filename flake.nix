{
  description = "Nested Wayland compositor demo shell (Niri host + Hyprland, labwc, Mutter, Umbriel)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
    }:
    let
      forAllSystems =
        f:
        nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (
          system:
          f {
            pkgs = import nixpkgs { inherit system; };
          }
        );
    in
    {
      devShells = forAllSystems (
        { pkgs }:
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              hyprland
              labwc
              mutter
              gsettings-desktop-schemas
              alacritty
              umbriel
              wayland-utils # wayland-info, for checking host protocol support
            ];

            shellHook = ''
              export DEMO_ROOT="$PWD"
              export XDG_CONFIG_HOME="$DEMO_ROOT"

              # Per-compositor config dirs under $XDG_CONFIG_HOME
              #   hypr/hyprland.lua
              #   labwc/rc.xml
              #   glib-2.0/settings/keyfile   (mutter, via GSettings keyfile backend)
              #   umbriel/config.toml
              mkdir -p \
                "$DEMO_ROOT/hypr" \
                "$DEMO_ROOT/labwc" \
                "$DEMO_ROOT/glib-2.0/settings" \
                "$DEMO_ROOT/umbriel"

              demo-hypr() {
                XDG_CONFIG_HOME="$DEMO_ROOT" Hyprland
              }

              demo-labwc() {
                XDG_CONFIG_HOME="$DEMO_ROOT" labwc -s alacritty
              }

              demo-mutter() {
                XDG_CONFIG_HOME="$DEMO_ROOT" GSETTINGS_BACKEND=keyfile \
                  mutter --devkit -- sh -c 'alacritty & alacritty & wait'
              }

              demo-umbriel() {
                XDG_CONFIG_HOME="$DEMO_ROOT" umbriel
              }

              export -f demo-hypr demo-labwc demo-mutter demo-umbriel

              echo "wayland-demo shell active (XDG_CONFIG_HOME=$XDG_CONFIG_HOME)"
              echo "Run: demo-hypr | demo-labwc | demo-mutter | demo-umbriel"
            '';
          };
        }
      );
    };
}
