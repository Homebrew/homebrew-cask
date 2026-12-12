cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.18.10-stable"
  sha256 arm:   "0c7b1e47008a0ff3ef760a4091826cdcb00fc2a4e5d95d255e871e2fb2bcdfce",
         intel: "5641c25b6f9120080b7503673913eaeddcba0f5b72b35a84b2d8a3c6f9cb04c9"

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
