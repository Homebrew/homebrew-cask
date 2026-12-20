cask "superwhisper" do
  arch intel: "-intel"

  version "3.9.1"
  sha256 arm:   "203f3e8491146cedc85e5a6264a98d6c24d93cbd49a9a9a03d4243d0451e7559",
         intel: "31fbdebe47aa53ec031d3966b13fc0ec68f9090f11d15fa7b464fdf861eb3418"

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
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.superduper.superwhisper.sfl*",
        "~/Library/Application Support/com.superduper.superwhisper",
        "~/Library/Application Support/superwhisper",
        "~/Library/Caches/com.superduper.superwhisper",
        "~/Library/HTTPStorages/com.superduper.superwhisper",
        "~/Library/Preferences/com.superduper.superwhisper.plist",
        "~/Library/Saved Application State/com.superduper.superwhisper.savedState",
        "~/Library/WebKit/com.superduper.superwhisper",
      ],
      rmdir: "~/Documents/superwhisper"
end
