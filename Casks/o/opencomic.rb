cask "opencomic" do
  arch arm: "-arm64"

  version "2.0.2"
  sha256 arm:   "61c81f3c68442185d276d9783da517b2d40e74f0fca5b516dc6c869875a14cc0",
         intel: "be9aa9a0115839e7afaf80a818df446372d6ddfcac3f428cd5feda4e74554357"

  url "https://github.com/ollm/OpenComic/releases/download/v#{version}/OpenComic-#{version}#{arch}.dmg"
  name "OpenComic"
  desc "Comic and Manga reader"
  homepage "https://opencomic.app/"

  depends_on :macos

  app "opencomic.app"

  uninstall quit: "org.opencomic.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.opencomic.app.sfl*",
    "~/Library/Application Support/OpenComic",
    "~/Library/Caches/opencomic",
    "~/Library/Preferences/org.opencomic.app.plist",
  ]
end
