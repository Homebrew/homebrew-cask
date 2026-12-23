cask "kiri" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.4"
  sha256 arm:   "58d78bf6812a1513d78989d3e9ec1815bcf248fdbbbd20fed7cdc4d2ae4be193",
         intel: "efcf4f030eb16b19ec91051e150bc9d7e1e76fed7c03f6825da2824207d434e9"

  url "https://github.com/libracoder/kiri/releases/download/v#{version}/Kiri-#{version}-#{arch}.dmg"
  name "Kiri"
  desc "Container runtime that runs Docker images in a Linux VM"
  homepage "https://runkiri.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Kiri.app"
  binary "#{appdir}/Kiri.app/Contents/MacOS/kiri"

  uninstall launchctl: [
              "dev.kiri.daemon",
              "dev.kiri.docker-socket",
              "dev.kiri.usb",
            ],
            quit:      "dev.kiri.app",
            delete:    [
              "/Library/PrivilegedHelperTools/dev.kiri.usb",
              "/Library/PrivilegedHelperTools/dev.kiri.usb.source",
              "/var/run/dev.kiri.usb.sock",
              "~/Library/LaunchAgents/dev.kiri.daemon.plist",
            ]

  zap script: {
        executable: "#{appdir}/Kiri.app/Contents/MacOS/kiri",
        args:       ["setup", "--uninstall"],
      },
      delete: "/etc/resolver/kiri.local",
      trash:  [
        "~/.docker/buildx/activity/kiri-build",
        "~/.docker/buildx/instances/kiri",
        "~/.docker/buildx/instances/kiri-build",
        "~/.docker/contexts/meta/80d7688032dda428a5d1e0eea7ad434d219b770b7d3a0646fd58695e40107755",
        "~/.kiri",
        "~/Library/Application Support/Kiri",
        "~/Library/Caches/dev.kiri.app",
        "~/Library/LaunchAgents/dev.kiri.daemon.plist",
        "~/Library/WebKit/dev.kiri.app",
      ],
      rmdir:  "~/Kiri"
end
