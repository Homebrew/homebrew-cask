cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.3.7-stable"
  sha256 arm:   "e84663097982b6cfb52eee722bbb5238c5e6b9f9be37d3f2c4462cd05caff0fe",
         intel: "986a96d6dee07fef313da27bf83efd2b466c7229fa15726d686e53fb62b87c79"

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
