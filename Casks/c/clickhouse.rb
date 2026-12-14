cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.20.21-stable"
  sha256 arm:   "28d538ed9dafc6cf03ae29be961d3357587d720974b4e6daca959d2fa6816b5c",
         intel: "2703be6f55b2d7627b2e9eec0030c7ecb4f03c8c640d654b06c0adef296dc47d"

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
