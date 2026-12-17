cask "yuzeguitarist-deck" do
  version "1.4.8"
  sha256 "583f248853f0e3c9402f26f0ed526b7aa17d0f6004df7ca2ed6f923d79bf0cba"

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
