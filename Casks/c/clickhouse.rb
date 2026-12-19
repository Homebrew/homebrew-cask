cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.25.11-stable"
  sha256 arm:   "ceab4f71b78de4cb7f0025887cd9ea457c42ddcdf86e7fd1b56f86b5392a0832",
         intel: "0573c3929814dd4732b906bb4fc302572584aed6c3642b9f1e6925be90455b60"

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
