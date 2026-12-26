cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.8.12-stable"
  sha256 arm:   "922c2330e2605b97f3d367349170679451416a9d882dadd94939c7118cdea873",
         intel: "c29942fbfb5d431e33802e6c0b808d26e9db369c01e2386512d906d5b3afeae4"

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
