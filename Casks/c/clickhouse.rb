cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.7.10-stable"
  sha256 arm:   "96856b2c87843bd8d424eacd2e637805751aa647548a9c63c2d35f2c5022fc45",
         intel: "41ac834c47605cbc34d49c04e8fde5ae967a3d53176a837907284e122f8e34ee"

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
