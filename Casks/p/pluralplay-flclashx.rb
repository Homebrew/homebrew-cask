cask "pluralplay-flclashx" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.13"
  sha256 arm:   "2bad785873a65b4004b018039c35904b6a7c027c501b70e7c6e7120eddfd72f4",
         intel: "7590917f18b1b6ecdea1d0af8d2203f2afcd6238144111486b982253a3b75bbb"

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
