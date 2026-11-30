cask "pluralplay-flclashx" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.9"
  sha256 arm:   "514d28e90d2d079a2bfc9b083e31fd177f50d09700a78f86903b64a605fa97b0",
         intel: "0f40ea8d0710f8f23743875dba93891085a82b979f4a3ee3edefee1b8bfbb3b3"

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
