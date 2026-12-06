cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.12.3-stable"
  sha256 arm:   "a024bb6b46cf52a988501c4d8c7aacd987bd348bcda0f004232216b8702d4fcc",
         intel: "d607cb93ba58039d771549297fc0935b5f3b06fb567a7b6cd45e50892e24cc28"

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
