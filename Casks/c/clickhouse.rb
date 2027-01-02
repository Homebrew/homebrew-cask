cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.15.4-stable"
  sha256 arm:   "5a8bb9ea83586e994c78553eb20d754076f84982f34a4075d0bf2ad1b6c5de81",
         intel: "43b867daff9961ea4f638dc88e12eefe8cdc54667bfd2fee64facee8134fe1bb"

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
