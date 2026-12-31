cask "tabletist" do
  version "2026.12.2"
  sha256 "9083a8fd268ebb06792b8d2a3101ea9287f9209732fe27b9cc791f4a1f4b8421"

  url "https://github.com/tabletist/tabletist/releases/download/v#{version}/tabletist-v#{version}-macos-universal.dmg"
  name "Tabletist"
  desc "Database client for PostgreSQL, MySQL, SQLite, BigQuery and data files"
  homepage "https://tabletist.com/"

  depends_on :macos

  app "Tabletist.app"

  zap trash: [
    "~/.tabletist",
    "~/Library/Application Support/dev.tabletist.Tabletist",
  ]
end
