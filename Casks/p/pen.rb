cask "pen" do
  arch arm: "arm64", intel: "x64"

  version "2.0.1"
  sha256 arm:   "71e45d16aa80bdbd3043e0e7d7ea961d95e6f3e45f0fba73f34e8d1f969583ff",
         intel: "730c4f9815834897c7e5fc9051980c1d88c5df69d866d4acb36e9b1518c479d7"

  url "https://github.com/highagency/pen-desktop-releases/releases/download/v#{version}/Pen-#{version}-mac-#{arch}.dmg"
  name "Pen"
  desc "Agentic design canvas"
  homepage "https://pen.dev/"

  auto_updates true
  depends_on macos: :ventura

  app "Pen.app"

  zap trash: [
    "~/.pencil",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.pencil.desktop.sfl*",
    "~/Library/Application Support/Pen",
    "~/Library/Caches/pen-updater",
    "~/Library/Logs/Pen",
    "~/Library/Preferences/dev.pencil.desktop.plist",
  ]
end
