cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.17.11-stable"
  sha256 arm:   "5d474dd9bce4c2c7aee000bc2c076cd3ad54497e6a446c689920353885d1edb1",
         intel: "d6c7afd02afd51f3f464a1992a54344ed2d0c18cbfe729e3fc3455a7e346a298"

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
