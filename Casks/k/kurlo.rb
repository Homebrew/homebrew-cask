cask "kurlo" do
  version "3.4.1"
  sha256 "34641ed4acb86a907fac5fd1f2449c409cbc6bbeaf84d7e6d42d66015d52f289"

  url "https://github.com/stormhop/kurlo/releases/download/v#{version}/kurlo-#{version}-darwin-universal.dmg"
  name "Kurlo"
  desc "API client"
  homepage "https://kurlo.dev/"

  auto_updates true
  depends_on macos: :monterey

  app "Kurlo.app"

  zap trash: [
        "~/Library/Application Support/Kurlo/locks",
        "~/Library/Application Support/Kurlo/logs",
        "~/Library/Caches/dev.kurlo.app",
        "~/Library/Preferences/dev.kurlo.app.plist",
        "~/Library/WebKit/dev.kurlo.app",
      ],
      rmdir: [
        "~/Documents/Kurlo",
        "~/Library/Application Support/Kurlo",
      ]
end
