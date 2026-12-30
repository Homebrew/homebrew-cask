cask "tamery" do
  arch arm: "arm64", intel: "x64"

  version "1.0.4"
  sha256 arm:   "8e6693fbfbe88ca9a41e2c2fd77a70ed67060af192a01fbd2de562bdf6826481",
         intel: "9babf022f4598ad499626e9e7560b77f552ca6dbd91cf08a1de18d6ebd9e96fb"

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
