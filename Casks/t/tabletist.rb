cask "tabletist" do
  version "0.9.0"
  sha256 "82417c9cb5b8b42d58d77f21b0ee1c5230fee994bde2e5b7376167ebc6eb782b"

  url "https://github.com/igor-alexandrov/tabletist/releases/download/v#{version}/tabletist-v#{version}-macos-universal.dmg"
  name "Tabletist"
  desc "Database client for PostgreSQL, MySQL, SQLite, BigQuery and data files"
  homepage "https://igor.works/tabletist/"

  depends_on :macos

  app "Tabletist.app"

  zap trash: [
    "~/.tabletist",
    "~/Library/Application Support/dev.tabletist.Tabletist",
  ]
end
