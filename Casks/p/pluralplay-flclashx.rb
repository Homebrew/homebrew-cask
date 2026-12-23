cask "pluralplay-flclashx" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.12"
  sha256 arm:   "c2113676e2435babc0c44acb4a2becbe770260a8c325e0c88ff50e0c984e52d0",
         intel: "f71f66ff52fa37f379bbc6406613e6b84e36f6c981c9117861e9a55708c494df"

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
