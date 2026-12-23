cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.5.12-stable"
  sha256 arm:   "246cf9e28e64d18cfc4fe17d27a1979a4ec9bb894acde626eddae0a23a15897a",
         intel: "e53a6658b231a42f1225bee6896f8a9f4a74cf0fa75e569175874350681c03cd"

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
