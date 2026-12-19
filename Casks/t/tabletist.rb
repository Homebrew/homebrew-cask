cask "tabletist" do
  version "0.11.1"
  sha256 "de7579551a9a4b6c49d907dd36e03c2c26de52dfb721711db9c5f348905ea256"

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
