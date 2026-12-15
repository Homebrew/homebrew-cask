cask "cisdem-duplicate-finder" do
  version "7.0.0"
  sha256 :no_check

  url "https://download.cisdem.com/cisdem-duplicatefinder.dmg",
      user_agent: :fake
  name "Cisdem Duplicate Finder"
  desc "Duplicate Finder"
  homepage "https://www.cisdem.com/duplicate-finder.html"

  livecheck do
    url "https://www.cisdem.com/duplicate-finder-mac/release-notes.html"
    regex(/(\d+(?:\.\d+)+)\(\d+(?:-\d+)+\)/i)
  end

  depends_on :macos

  installer manual: "Cisdem Duplicate Finder Installer.app"

  uninstall delete: "/Applications/Cisdem Duplicate Finder.app"

  zap trash: [
    "~/Library/Application Scripts/com.cisdem.duplicatefinder",
    "~/Library/Application Support/AnInstaller/com.cisdem.duplicatefinder",
    "~/Library/Application Support/com.cisdem.duplicatefinder",
    "~/Library/Caches/com.aneesoft.aninstaller.cisdem-duplicatefinder",
    "~/Library/Caches/com.cisdem.duplicatefinder",
    "~/Library/HTTPStorages/com.aneesoft.aninstaller.cisdem-duplicatefinder",
    "~/Library/HTTPStorages/com.cisdem.duplicatefinder",
    "~/Library/Logs/AnInstaller/com.cisdem.duplicatefinder",
    "~/Library/Preferences/com.aneesoft.aninstaller.cisdem-duplicatefinder.plist",
    "~/Library/Preferences/com.cisdem.duplicatefinder.plist",
  ]
end
