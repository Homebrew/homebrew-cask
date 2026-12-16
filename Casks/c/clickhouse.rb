cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.22.26-stable"
  sha256 arm:   "30578e1e1bda15e14aca3a63ec651ef7728430f306158c17385606582be43a48",
         intel: "8d7aa27c412b716b2b8f069d4549bd246aa3bd18e5d1db2dd5b9671611fa389a"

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
