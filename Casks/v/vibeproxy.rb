cask "vibeproxy" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.408"
  sha256 arm:   "f48ac95cd12612469f4e35affc49418c671eeb216b2514f35c5e2a7359799e26",
         intel: "e43a5d36d8c002109a089255cbf64e7b53270e9ba5aa72b932eef6c71f8112f1"

  url "https://github.com/automazeio/vibeproxy/releases/download/v#{version}/VibeProxy-#{arch}.dmg"
  name "VibeProxy"
  desc "Menu bar app for using AI subscriptions with coding tools"
  homepage "https://github.com/automazeio/vibeproxy"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "VibeProxy.app"

  zap trash: [
    "~/Library/HTTPStorages/com.vibeproxy.app",
    "~/Library/Preferences/com.vibeproxy.app.plist",
  ]
end
