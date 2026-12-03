cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.9.22-stable"
  sha256 arm:   "3098e164f55095fbab6897ba9ea8f11f235eb307f583052d406fe7c56cc902ef",
         intel: "812257771a50ead378b3e19330e96aa9f32389d7d9abb5bb814034f810d2e3ff"

  url "https://github.com/ClickHouse/ClickHouse/releases/download/v#{version}/clickhouse-macos#{arch}.zip"
  name "ClickHouse"
  desc "Column-oriented database management system"
  homepage "https://clickhouse.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+[._-](lts|stable))$/i)
  end

  depends_on :macos

  binary "clickhouse"

  zap :not_required
end
