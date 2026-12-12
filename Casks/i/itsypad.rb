cask "itsypad" do
  version "1.20.0"
  sha256 "c33ad743698a1375809352ed1bd4d822f66abc2a7831663c6dd7074a0a227096"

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
