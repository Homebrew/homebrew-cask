cask "tabletist" do
  version "2026.12.3"
  sha256 "94084d006371b93bc9fbfd6237b9b4a9cfda6ae1c8dc6629c6b4495bfffae3ec"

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
