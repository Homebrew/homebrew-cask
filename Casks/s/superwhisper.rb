cask "superwhisper" do
  arch intel: "-intel"

  version "3.9.0"
  sha256 arm:   "182fba51235d78810e297b8ce2e1b0cea0b5869994391767b3a9474250ab4fc9",
         intel: "ef00f7525f61f9efc1c61e72419b638603b402b25c2377e90d80fedccdb46757"

  url "https://builds.superwhisper.com/v#{version}/superwhisper#{arch}.zip"
  name "Superwhisper"
  desc "Dictation tool including LLM reformatting"
  homepage "https://superwhisper.com/"

  livecheck do
    url "https://builds.superwhisper.com/appcast-v2.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "superwhisper.app"

  uninstall quit: "com.superduper.superwhisper"

  zap trash: [
    "~/Documents/superwhisper",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.superduper.superwhisper.sfl*",
    "~/Library/Application Support/superwhisper",
    "~/Library/Caches/com.superduper.superwhisper",
    "~/Library/HTTPStorages/com.superduper.superwhisper",
    "~/Library/Preferences/com.superduper.superwhisper.plist",
    "~/Library/Saved Application State/com.superduper.superwhisper.savedState",
    "~/Library/WebKit/com.superduper.superwhisper",
  ]
end
