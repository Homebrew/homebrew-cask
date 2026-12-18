cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.24.18-stable"
  sha256 arm:   "dd8914a65155d4d8b7e4029daa305437896cd2ec6b73a5ca0393daaa4abc041a",
         intel: "ab2c2c675e6a07ca85a22025310cfd5ee68ea82f7dc251627634a62f4032be53"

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
