cask "pen" do
  arch arm: "arm64", intel: "x64"

  version "2.0.4"
  sha256 arm:   "8c5e22e8f232c361a7f13174d0910cde018583dd1329f1fe1dce8c3a91db5cab",
         intel: "f47cd30b3d1a686b6ba04ebc8d665423cb42efaae869a5b10bd6f1deeb46a84b"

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
