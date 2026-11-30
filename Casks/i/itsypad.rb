cask "itsypad" do
  version "1.19.0"
  sha256 "3e4514ef9c6dbcca49586e287f0cd8744b5552ac2a287e22e86948d56a3637dd"

  url "https://github.com/nickustinov/itsypad-macos/releases/download/v#{version}/Itsypad-#{version}.dmg"
  name "Itsypad"
  desc "Tiny, fast scratchpad and clipboard manager"
  homepage "https://github.com/nickustinov/itsypad-macos"

  depends_on macos: :sonoma

  app "Itsypad.app"

  zap trash: [
    "~/Library/Application Scripts/com.nickustinov.itsypad",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.nickustinov.itsypad.sfl*",
    "~/Library/Application Support/Itsypad",
    "~/Library/Containers/com.nickustinov.itsypad",
    "~/Library/Preferences/com.nickustinov.itsypad.plist",
  ]
end
