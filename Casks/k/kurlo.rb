cask "kurlo" do
  os = on_system_conditional macos: "darwin-universal.dmg", linux: "linux-amd64.AppImage"

  version "3.4.1"
  sha256 arm:          "34641ed4acb86a907fac5fd1f2449c409cbc6bbeaf84d7e6d42d66015d52f289",
         intel:        "34641ed4acb86a907fac5fd1f2449c409cbc6bbeaf84d7e6d42d66015d52f289",
         x86_64_linux: "66c159f13efbc5961705f2702013d157dc4e8b9055dbab5536261a8207a913ae"

  on_macos do
    depends_on macos: :monterey

    app "Kurlo.app"

    zap trash: [
          "~/Library/Application Support/Kurlo",
          "~/Library/Caches/dev.kurlo.app",
          "~/Library/Preferences/dev.kurlo.app.plist",
          "~/Library/WebKit/dev.kurlo.app",
        ],
        rmdir: "~/Documents/Kurlo"
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "kurlo-#{version}-linux-amd64.AppImage", target: "Kurlo.AppImage"

    zap trash: [
          "~/.cache/kurlo",
          "~/.config/Kurlo",
          "~/.local/share/kurlo",
        ],
        rmdir: "~/Documents/Kurlo"
  end

  url "https://github.com/stormhop/kurlo/releases/download/v#{version}/kurlo-#{version}-#{os}"
  name "Kurlo"
  desc "API client"
  homepage "https://kurlo.dev/"

  auto_updates true
end
