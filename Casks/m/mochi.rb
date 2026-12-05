cask "mochi" do
  arch arm: "-arm64"

  version "26.11.6"
  sha256 arm:   "e6b8d66642883fa83f0d6a96694cab76083da71853717f85adb8f925424aec9b",
         intel: "80d970c91f7e05b6714269a9e423c788598e119c96d32890e10d87ea21ab9c5d"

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
