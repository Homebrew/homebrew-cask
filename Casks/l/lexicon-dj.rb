cask "lexicon-dj" do
  arch arm: "aarch64", intel: "amd64"

  version "1.12.9"
  sha256 arm:   "f2bf1aeefbd8de08f7e16111bf77836ca7dd88558ab6b52a30131f3a03de2dff",
         intel: "e3f99ea548c55b871bd8688c940cd048da24d936b1a73da977bb347c0b873c1c"

  url "https://update.rekord.cloud/releases/lexicon/latest/lexicon-#{version}-mac-#{arch}.zip"
  name "Lexicon"
  desc "Library management for professional DJs"
  homepage "https://www.lexicondj.com/"

  livecheck do
    url "https://update.rekord.cloud/releases/lexicon/latest/appcast-#{arch}.rss"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on :macos

  app "Lexicon.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.rekord.cloud.lexicon.sfl*",
    "~/Library/Application Support/Lexicon",
    "~/Library/Caches/com.rekord.cloud.lexicon",
    "~/Library/HTTPStorages/com.rekord.cloud.lexicon",
    "~/Library/Logs/lexicon",
    "~/Library/Preferences/com.rekord.cloud.lexicon.plist",
  ]
end
