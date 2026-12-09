cask "proclaim" do
  arch arm: "-arm"

  version "4.23.0.0140"
  sha256 arm:   "d011d2f3db20e7813332425d70aba7a8dd1f0c949dc0a3a6b1f8f8f9b3597566",
         intel: "6ff7f7eda8c3858747fe30386b7ec8ff08d89cbd809cf9a000c1abdae278fa47"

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
