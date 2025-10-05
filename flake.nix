{
  description = "Tauri + React + pnpm development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay.url = "github:oxalica/rust-overlay";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, rust-overlay, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        overlays = [ (import rust-overlay) ];
        pkgs = import nixpkgs { inherit system overlays; };

        libraries = with pkgs; [
          webkitgtk_4_1
          gtk3
          cairo
          gdk-pixbuf
          glib
          dbus
          openssl
          librsvg
          libsoup_3
        ];

        packages = with pkgs; [
          # Rust 工具链
          rust-bin.stable.latest.default
          cargo-tauri

          # Node.js 和包管理器
          nodejs_20
          nodePackages.pnpm

          # 开发工具
          rust-analyzer
          pkg-config
          librsvg  # 提供 rsvg-convert 命令

          # 系统依赖
          dbus
          openssl
          glib
          gtk3
          libsoup_3
          webkitgtk_4_1
        ];
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = packages;

          shellHook = ''
            echo "🦀 Rust $(rustc --version)"
            echo "📦 Cargo $(cargo --version)"
            echo "🌐 Node.js $(node --version)"
            echo "📦 pnpm $(pnpm --version)"
            echo "🚀 Tauri development environment ready!"
          '';

          RUST_SRC_PATH = "${pkgs.rust-bin.stable.latest.default}/lib/rustlib/src/rust/library";

          LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath libraries;

          XDG_DATA_DIRS = pkgs.lib.concatStringsSep ":" [
            "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
            "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
            "$XDG_DATA_DIRS"
          ];
        };
      }
    );
}
