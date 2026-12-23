cask "halloy" do
  version "2026.10.1"
  sha256 "ed68eff66295ae1fa950eca112a5c4221b632154e501a4960c7cf4cfa4e8e093"

  url "https://github.com/squidowl/halloy/releases/download/#{version}/halloy.dmg"
  name "Halloy"
  desc "IRC client"
  homepage "https://halloy.chat/"

  depends_on :macos

  app "Halloy.app"

  zap trash: [
    "~/Library/Application Support/halloy",
    "~/Library/Saved Application State/org.squidowl.halloy.savedState",
  ]
end
