cask "opencomic" do
  arch arm: "-arm64"

  version "2.0.1"
  sha256 arm:   "10b66565e2ada64a9faa0d20c9eb96137fc85810fe22b4b3d01b590904b09cb8",
         intel: "98ed122113d7fa6593871e9e73f29a04f997bb5a9316c4beb4bd35b509470959"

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
