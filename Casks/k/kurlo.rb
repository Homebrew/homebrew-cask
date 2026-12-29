cask "kurlo" do
  version "3.4.0"
  sha256 "bb3528a31207dfe918d1304f9d9eed5a6e355e15ad44dc4d9bf6058afabd3a7b"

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
