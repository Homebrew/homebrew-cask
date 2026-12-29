cask "itsypad" do
  version "2.0.0"
  sha256 "8d409bdc7077d1a1392b12de7b082e33c326d500f2689d354feae18d4ca94a53"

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
