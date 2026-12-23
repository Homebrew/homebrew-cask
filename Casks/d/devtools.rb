cask "devtools" do
  arch arm: "arm64", intel: "x64"

  version "2.13.0"
  sha256 arm:   "347f50c241b5bb1e5c7bd13348005f651ecebe4b3c9cbf97970901d68da87f7a",
         intel: "e84b2d19c9a9c4fe9e483182a43da0b5e156046cfdf25f48913a865782b0482a"

  url "https://github.com/me-shaon/devtools/releases/download/v#{version}/DevToolsApp-macos-#{arch}.dmg"
  name "DevTools"
  desc "Collection of developer utilities"
  homepage "https://github.com/me-shaon/devtools"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "DevToolsApp.app"

  zap trash: [
    "~/Library/Application Support/com.meshaon.devtoolsapp",
    "~/Library/Caches/com.meshaon.devtoolsapp",
    "~/Library/Preferences/com.meshaon.devtoolsapp.plist",
    "~/Library/Saved Application State/com.meshaon.devtoolsapp.savedState",
    "~/Library/WebKit/com.meshaon.devtoolsapp",
  ]
end
