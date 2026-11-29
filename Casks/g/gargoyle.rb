cask "gargoyle" do
  version "2026.2"
  sha256 "3b2ae8f4394eb99441f599a649a6090a3807ec0deac703882e5cfd195018e504"

  url "https://github.com/garglk/garglk/releases/download/#{version}/Gargoyle-#{version}.dmg"
  name "Gargoyle"
  desc "IO layer for interactive fiction players"
  homepage "https://github.com/garglk/garglk"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Gargoyle.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.googlecode.garglk.launcher.sfl*",
    "~/Library/Preferences/com.googlecode.garglk.Launcher.plist",
    "~/Library/Saved Application State/com.googlecode.garglk.Launcher.savedState",
  ]
end
