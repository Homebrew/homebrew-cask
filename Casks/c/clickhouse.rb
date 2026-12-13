cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.19.9-stable"
  sha256 arm:   "f48c7451c376de2618b86efe91c88d210c27c2821eb45adab79d2a55ad8c0251",
         intel: "a93a553a9889b4bccade57ff226cf1c354fc11b5996270448db7d2729a422d76"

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
