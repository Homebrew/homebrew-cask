cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.21.36-stable"
  sha256 arm:   "90a0447450858ee3f76b23a50c0e223ce67eed5ea0ae1ef04b779781be3c35b4",
         intel: "ad360cecec61a809b840b6b0cf5e77787fff44822855e1ec5efa507bbf4bcc5b"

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
