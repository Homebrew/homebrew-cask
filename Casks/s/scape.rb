cask "scape" do
  arch arm: "arm64", intel: "x64"

  version "0.61.1185"
  sha256 :no_check

  url "https://api.v2.scape.app/desktop/download?arch=#{arch}&platform=darwin"
  name "Scape"
  desc "Email client with an AI assistant"
  homepage "https://scape.app/"

  livecheck do
    url :url
    regex(/Scape[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on macos: :monterey

  app "Scape.app"

  zap trash: [
    "~/Library/Application Support/Scape",
    "~/Library/Caches/scape-desktop-updater",
    "~/Library/Logs/Scape",
    "~/Library/Preferences/com.todesktop.250714ze0s6yf.plist",
  ]
end
