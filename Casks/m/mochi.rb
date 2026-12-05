cask "mochi" do
  arch arm: "-arm64"

  version "26.11.5"
  sha256 arm:   "e7c522d3617495f0ab362b5c83fa6abda351690c8eeb8cc12c19fabaad909cab",
         intel: "2be46cbdd78814df5fe7b7fcefb7494e61ab3c2bdf851bb36189a382652052bd"

  url "https://download.mochi.cards/releases/Mochi-#{version}#{arch}.dmg"
  name "Mochi"
  desc "Study notes and flashcards using spaced repetition"
  homepage "https://mochi.cards/"

  livecheck do
    url "https://download.mochi.cards/releases/latest-mac.yml"
    strategy :electron_builder
  end

  depends_on :macos

  app "Mochi.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.msteedman.mochi.sfl*",
    "~/Library/Application Support/mochi",
    "~/Library/Logs/Mochi",
    "~/Library/Preferences/com.msteedman.mochi.plist",
    "~/Library/Saved Application State/com.msteedman.mochi.savedState",
  ]
end
