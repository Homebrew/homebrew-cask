cask "devtools" do
  arch arm: "arm64", intel: "x64"

  version "2.12.0"
  sha256 arm:   "8a88a42ce16563157c38704c65607325e998de9ef469af98d16f00a575a80075",
         intel: "244a978ddc39303331c738fd418d52bf1b74c980bf191435395ba13b82311e70"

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
