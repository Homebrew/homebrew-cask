cask "exist-db" do
  version "6.4.2"
  sha256 "46e3d0b900314afc96971d59d535b94c988812c58c4d5aae767ec60281e431c9"

  url "https://github.com/eXist-db/exist/releases/download/eXist-#{version}/eXist-db-#{version}-notarized.dmg"
  name "eXist-db"
  desc "Native XML database and application platform"
  homepage "https://exist-db.org/exist/apps/homepage/index.html"

  depends_on :macos

  app "eXist-db.app"

  zap trash: "~/Library/Application Support/org.exist"

  caveats do
    depends_on_java "8"
  end
end
