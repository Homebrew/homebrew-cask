cask "atzu" do
  version "1.6.1"
  sha256 "1c3d2a52791be8d2214299bdd2219683da73116e03bc04ff6ac2cf8794326b1e"

  url "https://downloads.refreshyourmac.com/RefreshYourMac-#{version}.dmg",
      verified: "downloads.refreshyourmac.com/"
  name "Atzuno Safe Data Cleaner"
  desc "Disk cleaner that rates what is safe to delete before removing anything"
  homepage "https://www.atzuno.com/safe-data-cleaner/"

  livecheck do
    url "https://downloads.refreshyourmac.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Atzu.app"

  zap trash: [
    "~/Library/Application Support/com.johnsheehy.RefreshYourMac",
    "~/Library/Application Support/RefreshYourMac",
    "~/Library/HTTPStorages/com.johnsheehy.RefreshYourMac",
    "~/Library/Preferences/com.johnsheehy.RefreshYourMac.plist",
    "~/Library/WebKit/com.johnsheehy.RefreshYourMac",
  ]
end
