cask "default-folder-x" do
  version "6.3.4"
  sha256 :no_check # required as upstream package is updated in-place

  url "https://www.stclairsoft.com/download/DefaultFolderX-#{version}.dmg"
  name "Default Folder X"
  desc "Utility to enhance the Open and Save dialogs in applications"
  homepage "https://www.stclairsoft.com/DefaultFolderX/"

  livecheck do
    url "https://www.stclairsoft.com/cgi-bin/sparkle.cgi?DX#{version.major}"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on :macos

  app "Default Folder X.app"

  uninstall quit: "com.stclairsoft.DefaultFolderX*"

  zap trash: [
    "~/Library/Application Scripts/com.stclairsoft.DefaultFolderX*.DrawerButtonExtension",
    "~/Library/Application Scripts/com.stclairsoft.DefaultFolderX*.MenuButtonExtension",
    "~/Library/Application Support/.com.stclairsoft",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.stclairsoft.defaultfolderx*.sfl*",
    "~/Library/Application Support/com.stclairsoft.DefaultFolderX*",
    "~/Library/Caches/com.stclairsoft.DefaultFolderX*",
    "~/Library/Containers/com.stclairsoft.DefaultFolderX*.DrawerButtonExtension",
    "~/Library/Containers/com.stclairsoft.DefaultFolderX*.MenuButtonExtension",
    "~/Library/Preferences/com.stclairsoft.DefaultFolderX*.plist",
  ]
end
