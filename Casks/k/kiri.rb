cask "kiri" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "03dd795f33f4081b4a79117e33546ddc61e770824d32e424dca02300b856e67a",
         intel: "9b5ede28f9be4e752b75ed68422f49144f80b9b11b3361c1b22d382ba7cedbc2"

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
