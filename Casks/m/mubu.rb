cask "mubu" do
  arch arm: "-arm64"

  version "6.2.1"
  sha256 arm:   "5abf1130af7b58d033b4835c9d74a54a24b76f7361488bed180027154fa6f526",
         intel: "22780aea51d336ca267648bf2f0a1f653abdb29b2b92aa47ee18f274b7c00068"

  url "https://assets.mubu.com/client/#{version}/Mubu-#{version}#{arch}.dmg"
  name "Mubu"
  desc "Outline note taking and management app"
  homepage "https://mubu.com/"

  livecheck do
    url "https://api2.mubu.com/v3/api/desktop_client/latest_version"
    strategy :json do |json|
      json.dig("data", "mac")
    end
  end

  auto_updates true
  depends_on :macos

  app "幕布.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.mubu.desktop.sfl*",
    "~/Library/Application Support/幕布",
    "~/Library/Preferences/com.mubu.desktop.plist",
    "~/Library/Saved Application State/com.mubu.desktop.savedState",
  ]
end
