cask "vibeproxy" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.413"
  sha256 arm:   "a95ec52ce786922530f3fda3df1a076bfcb1897b3b0c4a7e2ce89f7da3363426",
         intel: "a45d9dd45a5670cc05181dc5570c4cf004d83f3e8f9bed2e5d484d2e09370884"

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
