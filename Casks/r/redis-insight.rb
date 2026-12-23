cask "redis-insight" do
  arch arm: "arm64", intel: "x64"

  version "3.12.0"
  sha256 arm:   "c468fe0049e4bc07b6332079d61c22c70235f49e721c75b6751498c1eab5f7ce",
         intel: "b7e3a87e149419aec449cf7085c7bf325f57e88354313d2e6ea85ed4f9423f1b"

  url "https://s3.amazonaws.com/redisinsight.download/public/releases/#{version}/Redis-Insight-mac-#{arch}.dmg"
  name "Redis Insight"
  desc "GUI for streamlined Redis application development"
  homepage "https://redis.io/insight/"

  livecheck do
    url "https://s3.amazonaws.com/redisinsight.download/public/upgrades-v#{version.major}/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "Redis Insight.app"

  zap trash: [
    "~/.redisinsight-app",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.redislabs.redisinsight-v*.sfl*",
    "~/Library/Application Support/RedisInsight",
    "~/Library/Caches/org.RedisLabs.RedisInsight-V*",
    "~/Library/Caches/org.RedisLabs.RedisInsight-V*.ShipIt",
    "~/Library/HTTPStorages/org.RedisLabs.RedisInsight-V*",
    "~/Library/Logs/RedisInsight",
    "~/Library/Preferences/org.RedisLabs.RedisInsight-V*.plist",
    "~/Library/Saved Application State/org.RedisLabs.RedisInsight-V*.savedState",
  ]
end
