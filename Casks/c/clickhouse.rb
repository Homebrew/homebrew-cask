cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.15.10-stable"
  sha256 arm:   "77b71433318edabec23169264c25bd500c9992325e3d2a063d4adb1e36823fb9",
         intel: "02a584669141298db0f81b6eb040c306e5dbc37b835523f758da46632f4f5850"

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
