cask "mubu" do
  arch arm: "-arm64"

  version "6.3.1"
  sha256 arm:   "fa4062b4d8c0d0bf101e3c28eb599f6c753769e3d0b142c240b3b45718c7e17a",
         intel: "361842a0aace83041dcb45a74d171735810bc5b1aa6e6f799aacef588ec77afb"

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
