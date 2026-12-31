cask "tamery" do
  arch arm: "arm64", intel: "x64"

  version "1.0.5"
  sha256 arm:   "dc31f0409b3b80cd2710a915825c4bb223bdc88896a3c90665224b29b227a894",
         intel: "297be2903b88560aea4eec64dd9d1e042d72aacf967a133531785e857305c104"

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
