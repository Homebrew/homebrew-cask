cask "jabref" do
  arch arm: "silicon", intel: "intel"

  version "6.0"
  sha256 arm:   "a8ad2f863c7b475449e8e8f446faad5ec8fea1288c0499351e3d6733c5c9ca56",
         intel: "4bdf57d25d0b477a99eb2985b70ba25c7d79048e45d4e64c3b09aedf4116cd79"

  url "https://github.com/JabRef/jabref/releases/download/v#{version}/JabRef-#{version}_#{arch}.dmg"
  name "JabRef"
  desc "Reference manager to edit, manage and search BibTeX files"
  homepage "https://www.jabref.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "JabRef.app"

  uninstall quit: "org.jabref"

  zap trash: [
    "/var/db/receipts/JabRef.bom",
    "/var/db/receipts/JabRef.plist",
    "~/Library/Application Support/JabRef",
    "~/Library/Logs/jabref",
    "~/Library/Preferences/org.jabref.cli.plist",
    "~/Library/Saved Application State/org.jabref.cli.savedState",
  ]
end
