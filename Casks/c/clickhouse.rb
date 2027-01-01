cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.14.7-stable"
  sha256 arm:   "95505119e35e9e0411083428cdde470795f4319793a012a4ae1faae0587fdb1a",
         intel: "900d71d2e8a01833a1cbd01b126d25989528411b932ff1460bb74f290e57b371"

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
