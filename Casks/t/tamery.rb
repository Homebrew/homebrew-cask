cask "tamery" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "2b971f5c2a40f221dcf7c56744e424edb84f6958e6a317310f1b0e714c7762bd",
         intel: "3125410e058374284bbfedc803ada93bcd5cc807d700259dc31ab036ae09a3d8"

  url "https://download.tamery.app/versions/#{version}/mac/dmg/#{arch}"
  name "Tamery"
  desc "AI-powered database client"
  homepage "https://tamery.app/"

  livecheck do
    url "https://download.todesktop.com/2610172p48e2t/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Tamery.app"

  # `quit:` and `TERM` only hide the app while its MCP server is running
  uninstall quit:   "com.wannabespace.tamery",
            signal: ["KILL", "com.wannabespace.tamery"]

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.wannabespace.tamery.sfl*",
    "~/Library/Application Support/Tamery",
    "~/Library/Caches/@tamerydesktop-updater",
    "~/Library/HTTPStorages/com.wannabespace.tamery",
    "~/Library/Preferences/com.wannabespace.tamery.plist",
    "~/Library/Saved Application State/com.wannabespace.tamery.savedState",
  ]
end
