cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.6.4-stable"
  sha256 arm:   "14705b047993340a9c62a07406e876c3e5420c190e4110cbc2a933407ddb4dc7",
         intel: "e91c52d5b470dbdb3faf33ffb4641ff7ff1adbd72c09f356d21b4623ca4e5d62"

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
