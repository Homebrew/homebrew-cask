cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.23.9-stable"
  sha256 arm:   "738fdf2b1a41ac4e1ac6409d5c642a8d376d202af741ae4d31bb88f1bc77bf7e",
         intel: "144ecbc79e81092548a3c0099b91f2ae9863cb23310006bca550df05213517dd"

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
