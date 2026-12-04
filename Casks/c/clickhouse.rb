cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.10.7-stable"
  sha256 arm:   "b55cad7f37fe7e4ca576fa8044ef0b91d3898bf05d050af749cd15474a28ccae",
         intel: "97baf90de7ff492f8ad595963e422aa04bccd16e56147e1e596746a6127cb1db"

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
