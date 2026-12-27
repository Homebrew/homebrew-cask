cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.9.19-stable"
  sha256 arm:   "2b16ec63dcd71747e1e1245d67086809eed36fe3af99201d37d5117a03777130",
         intel: "f6e4ea895467d5366a147090e9e37eee95b60bc2d65e11b2b20ffce7d18dd4c9"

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
