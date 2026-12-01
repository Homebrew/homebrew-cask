cask "devtools" do
  arch arm: "arm64", intel: "x64"

  version "2.11.1"
  sha256 arm:   "2fe23660433da8a438d29afd9656782c243be6a7e42cfde729987a1d149afeb5",
         intel: "b31bbe7c950ccce78d03a775e15ae2e327741471f35b876214e6c1c5775ded7b"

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
