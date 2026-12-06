cask "proclaim" do
  arch arm: "-arm"

  version "4.23.0.0138"
  sha256 arm:   "99a527cce751cdc13fd4f0ce8e73cbdb019a86c444a917416cdbb8f40db9f2a2",
         intel: "6b02cc1657c1d927ad3c388a53f7ca3a31b58353809f8e7a02a1c7c2ca54ecd3"

  url "https://downloads.logoscdn.com/Proclaim/Installer/#{version}/Proclaim#{arch}.dmg"
  name "Proclaim"
  desc "Church presentation software"
  homepage "https://proclaim.logos.com/"

  livecheck do
    url "https://clientservices.logos.com/update/v1/feed/proclaim-mac/stable.xml"
    strategy :xml do |xml|
      xml.get_elements("//logos:version")&.map { |item| item.text&.strip }
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Proclaim.app"

  zap trash: [
    "~/Library/Application Support/Proclaim",
    "~/Library/Preferences/com.logos.Proclaim.plist",
    "~/Library/Saved Application State/com.logos.Proclaim.savedState",
  ]
end
