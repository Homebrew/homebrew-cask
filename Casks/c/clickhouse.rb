cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.6.9-stable"
  sha256 arm:   "3ac30eaaf11a9153cefa4c43789f588c75ec7e11d4be33b633362f7a07339820",
         intel: "86e23e6c47688e10b0ab2a4273b821b7ba2daa8300b8774f734c4d1a057ad649"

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
