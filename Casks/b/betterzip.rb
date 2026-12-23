cask "betterzip" do
  version "6.2.1"
  sha256 "aae324b9ea73f77cca714ae1411dde0b54cf5be844161b6f9b1f44b8949c3fad"

  url "https://macitbetter.com/dl/BetterZip-#{version}.zip"
  name "BetterZip"
  desc "Utility to create and modify archives"
  homepage "https://macitbetter.com/"

  livecheck do
    url "https://macitbetter.com/BetterZip.zip"
    strategy :header_match
  end

  auto_updates true
  depends_on macos: :ventura

  app "BetterZip.app"
  binary "#{appdir}/BetterZip.app/Contents/Resources/betterzip"

  uninstall quit: "com.macitbetter.betterzip"

  zap trash: [
    "~/Library/Application Scripts/79RR9LPM2N.group.com.macitbetter.betterzip*",
    "~/Library/Application Scripts/com.macitbetter.betterzip*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.macitbetter.betterzip.sfl*",
    "~/Library/Application Support/com.macitbetter.betterzip",
    "~/Library/Caches/com.apple.helpd/Generated/com.macitbetter.betterzip.help*",
    "~/Library/Caches/com.macitbetter.betterzip",
    "~/Library/Containers/com.macitbetter.betterzip*",
    "~/Library/Group Containers/79RR9LPM2N.group.com.macitbetter.betterzip*",
    "~/Library/HTTPStorages/com.macitbetter.betterzip",
    "~/Library/Preferences/com.macitbetter.betterzip.plist",
    "~/Library/Saved Application State/com.macitbetter.betterzip.savedState",
    "~/Library/WebKit/com.macitbetter.betterzip",
  ]
end
