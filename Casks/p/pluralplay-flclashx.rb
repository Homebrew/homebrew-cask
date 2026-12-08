cask "pluralplay-flclashx" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.11"
  sha256 arm:   "f065bf596663aa31068a202a3b286b5c315c2daeb160c073e3e978f02df7b4b7",
         intel: "5700ffdb63f4c64add2c275732213fea33aa7a918261a5b2e082c60c868e5033"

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
