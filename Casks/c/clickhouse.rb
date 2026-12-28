cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.10.4-stable"
  sha256 arm:   "4f6491c4a9d6d428d65626edf7ac6323043de86b9c0214e59ff79b22c69a9f45",
         intel: "0013c8c67b2943a43e608f80e88695ab0e16721d27ad5e4cf6b33fad00ea2b66"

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
