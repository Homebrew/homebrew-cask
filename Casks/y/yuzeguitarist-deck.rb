cask "yuzeguitarist-deck" do
  version "1.4.9"
  sha256 "5880a518652d750b5779962cc9f7817e9d404468a98eb861d22a2d022063a7a4"

  url "https://github.com/yuzeguitarist/Deck/releases/download/v#{version}/Deck.dmg"
  name "Deck"
  desc "Clipboard manager"
  homepage "https://deckclip.app/"

  auto_updates true
  depends_on macos: :sonoma

  app "Deck.app"
  binary "#{appdir}/Deck.app/Contents/Resources/deckclip"

  zap trash: [
    "~/Library/Application Scripts/com.yuzeguitar.Deck",
    "~/Library/Application Support/Deck",
    "~/Library/HTTPStorages/com.yuzeguitar.Deck",
    "~/Library/HTTPStorages/com.yuzeguitar.Deck.binarycookies",
    "~/Library/HTTPStorages/Deck",
    "~/Library/Preferences/com.yuzeguitar.Deck.plist",
  ]
end
