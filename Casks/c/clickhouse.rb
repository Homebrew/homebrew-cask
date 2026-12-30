cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.12.6-stable"
  sha256 arm:   "634441bb852f73a4930b153a3ed928b024a3d7ea475cd08b1a2aeb0fa835e1e3",
         intel: "a74477becd8e6613bce7cb086cfdf962ceb29ab6b41c241d093900e570960e6a"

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
