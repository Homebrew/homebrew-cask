cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.4.14-stable"
  sha256 arm:   "b90525ad6ba5ada08e130883e2eb41c6dc68faa4d56d164964c3e063f2bfe4d6",
         intel: "680165a0d8821514b427aafdb293e2bdf999729808bce9f96cf0127c32474f94"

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
