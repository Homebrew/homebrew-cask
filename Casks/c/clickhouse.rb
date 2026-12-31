cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.13.5-stable"
  sha256 arm:   "fdd91ea783cb36c672add8eda53a0507b6f266ff4899cc0f8de3bc47350c8bc1",
         intel: "07e17c9dd79d2e3c1c9a129e199592ae99f5b387805d5070ef28a6f26a2634ab"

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
