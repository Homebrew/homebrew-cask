cask "pen" do
  arch arm: "arm64", intel: "x64"

  version "2.0.3"
  sha256 arm:   "e538af4c65395f73f991fbaafec3ed495945617b9ad2b9c91b0be79d40894f3e",
         intel: "e9eb1bcd0cb3f51bf843bbd8ed02519a932189391b37696b0cc494fb62973c3f"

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
