cask "pen" do
  arch arm: "arm64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "dadde7247e371399d95afa1faaa568c731f932ed55f59b2ba41e7d478b733e20",
         intel: "60c10755e5b7a71ed5fa59c5a62d69800c85f0e3d0e6055e6bf353bc8e3fbc68"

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
