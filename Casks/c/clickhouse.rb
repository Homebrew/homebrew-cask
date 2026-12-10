cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.16.15-stable"
  sha256 arm:   "428c816d88953342747d496bf7fb5a503aeae15d19ec4c9b4b8204cf8ce16a06",
         intel: "9fed65a67cb92148ebf6bba6c5bdc08d42af8dd4cf026ec9f63ab8bff7e70769"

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
