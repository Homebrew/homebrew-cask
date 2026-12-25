cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.7.8-stable"
  sha256 arm:   "1d4599be00144b23755e63cd20b2629b184f8e9e6feebbcdfdb37a632bf2d136",
         intel: "c0722b796e779cf5ad38c736ec834419600bfe860002cd1df1257fb4a5499118"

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
