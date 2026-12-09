cask "flox" do
  arch arm: "aarch64", intel: "x86_64"

  on_arm do
    version "1.21.0"
    sha256 "3004840f2ae030f685d2295252bc42ecd073c32a05d9d2e5b9bfbb340f0cdb2d"

    livecheck do
      url "https://downloads.flox.dev/by-env/stable/LATEST_VERSION"
      regex(/^v?(\d+(?:\.\d+)+)$/i)
    end
  end
  on_intel do
    version "1.21.0"
    sha256 "885ef6e3680c640cf9f962d729398d468d6a764251aae04dd9dbba18228d539a"

    livecheck do
      skip "Legacy version"
    end
  end

  url "https://downloads.flox.dev/by-env/stable/osx/flox-#{version}.#{arch}-darwin.pkg"
  name "flox"
  desc "Manages environments across the software lifecycle"
  homepage "https://flox.dev/"

  depends_on :macos

  pkg "flox-#{version}.#{arch}-darwin.pkg"

  uninstall launchctl: [
              "org.nixos.darwin-store",
              "org.nixos.nix-daemon",
            ],
            quit:      [
              "org.nixos.darwin-store",
              "org.nixos.nix-daemon",
            ],
            script:    {
              executable: "/usr/local/share/flox/scripts/uninstall",
              sudo:       true,
            },
            pkgutil:   "com.floxdev.flox"

  zap script: {
        executable: "/usr/local/share/flox/scripts/uninstall_zap",
        args:       ["--zap"],
        sudo:       true,
      },
      trash:  [
        "/etc/flox-version.update",
        "/etc/nix/nix.conf.bak",
        "/usr/local/share/flox/scripts/uninstall_zap",
        "~/.cache/flox",
        "~/.config/flox",
        "~/.local/share/flox",
        "~/.local/state/flox",
      ]
end
