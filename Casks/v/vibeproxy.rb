cask "vibeproxy" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.411"
  sha256 arm:   "511a61ec875dd2e468338ff2e0e2ed8e29a16501bf540411162613c4592ca4a3",
         intel: "4c1f926f78d3daa19d013b5e34804db49e1285392879693e85b3b338ba70816e"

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
