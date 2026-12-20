cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.2.9-stable"
  sha256 arm:   "f823c712da05f60205b4c0cbd4ea03ecb17c3506846615385b0eb40d7bf19f54",
         intel: "74cfc58f9c4465a742b4ddbf3f2023facfc5a08cdc866a9f43f9952c72b25145"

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
