cask "vibeproxy" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.407"
  sha256 arm:   "a9e090022adfd844996aa7896ea79ab0ce7c7e263edf7570cb128ef97860d6b3",
         intel: "e461baea7e4a64ac51f8c64b466b488f215ae131a7c7401984583302b0523967"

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
