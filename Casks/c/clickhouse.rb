cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.11.7-stable"
  sha256 arm:   "a6ecc88f5117c74fa6f5ee9bf8ee4ff873b6f0af6a9311d6c3c2136e68c35ce9",
         intel: "1c37698229a9a8d88c7d50e2907f6a75c6b1cdb3c77e448c54fc7fb58e085115"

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
