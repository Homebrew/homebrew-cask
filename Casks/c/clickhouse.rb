cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.14.9-stable"
  sha256 arm:   "d41b1568f4f7076efb7264f75b29d985e93566957a353e58849d8f20e9205678",
         intel: "ae4612d9f6c8c9d04a19fac1138f460fc8896a20c149dc2505b9cb791ce45d78"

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
