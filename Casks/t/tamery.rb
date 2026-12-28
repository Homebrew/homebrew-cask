cask "tamery" do
  arch arm: "arm64", intel: "x64"

  version "1.0.3"
  sha256 arm:   "53d7b5b40835f2acc9a1875554076223e8349a8c732802d207f0846852cd74aa",
         intel: "2cecf66d962d9e157ecb3def5bb3526e83ebaabf526b2396105888cdde82521f"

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
