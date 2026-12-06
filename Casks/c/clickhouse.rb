cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.11.13-stable"
  sha256 arm:   "18f93e6bfb61f0d159463e86387547fed2f6403f556ae81242368535b6bc320c",
         intel: "4d2e39482155af365dbada1c57328c9b5059e49f16237882cc4622b3749552bd"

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
