cask "pacifist" do
  version "4.1.6"
  sha256 "4d929772eb822b2e994e0876d6a0a0aa0067088f3cfadc595021dd79ddec1304"

  url "https://www.charlessoft.com/pacifist_download/Pacifist_#{version}.dmg"
  name "Pacifist"
  desc "Extract files and folders from package files, disk images, and archives"
  homepage "https://www.charlessoft.com/"

  livecheck do
    url "https://www.charlessoft.com/cgi-bin/pacifist_sparkle.cgi"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "Pacifist.app"
  binary "#{appdir}/Pacifist.app/Contents/Resources/usr/bin/pacifist"

  uninstall quit: "com.charlessoft.pacifist"

  zap trash: [
    "~/Library/Application Scripts/*com.charlessoft.pacifist*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.charlessoft.pacifist.sfl*",
    "~/Library/Containers/com.charlessoft.pacifist",
    "~/Library/Group Containers/HRLUCP7QP4.com.charlessoft.pacifist.suite",
    "~/Library/Preferences/com.charlessoft.pacifist.plist",
    "~/Library/Saved Application State/com.charlessoft.pacifist.savedState",
  ]
end
