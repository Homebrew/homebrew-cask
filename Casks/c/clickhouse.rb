cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.1.2964-stable"
  sha256 arm:   "02ccf08599112391ab755be03c337cc2948dd48dfde8b44d89afb5496d664177",
         intel: "3edc6121129f1376acf85ca17291e1a176cc7066f3151eac402d3c6234a0a654"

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
