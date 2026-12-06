cask "pluralplay-flclashx" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.10"
  sha256 arm:   "fd4496875a03f227a0b62ebd75ff4525d9519285b9aff9e37780a1b366ff5e1a",
         intel: "3389e9f23729024f9d94fefa27460c70d4cdd8bcb2284479c4c087f51a6f7bd5"

  url "https://github.com/pluralplay/FlClashX/releases/download/v#{version}/FlClashX-macos-#{arch}.dmg"
  name "FlClashX"
  desc "Cross-platform proxy client based on ClashMeta"
  homepage "https://github.com/pluralplay/FlClashX"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "FlClashX.app"

  zap trash: [
    "~/Library/Application Support/com.follow.clashx",
    "~/Library/Application Support/FlClashX",
    "~/Library/Caches/com.follow.clashx",
    "~/Library/Preferences/com.follow.clashx.plist",
  ]
end
