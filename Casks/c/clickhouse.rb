cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.8.18-stable"
  sha256 arm:   "7e896d3ebd82da41be514b32a5b5e6ccd6816320f3bf85938eac477e5eb02f04",
         intel: "a71e318f3741459777c60d8afe9c7b584a80642391a197700c28715d1d398725"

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
