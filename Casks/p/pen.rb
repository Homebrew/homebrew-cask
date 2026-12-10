cask "pen" do
  arch arm: "arm64", intel: "x64"

  version "2.0.2"
  sha256 arm:   "8d875ea602d821a2a440254d091071c11f3c495ab41e3a2a39a10ae538ef1bb3",
         intel: "0960497472263845937d3a6017ba73715e328c2b424ae345c701be52158573a6"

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
