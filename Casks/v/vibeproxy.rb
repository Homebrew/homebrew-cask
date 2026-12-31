cask "vibeproxy" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.412"
  sha256 arm:   "3b60c378cbd0f8072436d7fe7aa15108c4214bbc1afc63849254038b83c73aba",
         intel: "1f573b2e0e81ceec7fdcdd7cf16e54bb3ec7816785e2163f0d67b5478137e2f2"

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
