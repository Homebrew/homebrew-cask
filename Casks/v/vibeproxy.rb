cask "vibeproxy" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.410"
  sha256 arm:   "3651b220994168c765d831f2359d539842ca3521ddbd3cb23f4bbdd4246d6088",
         intel: "9d93191efeb4c2cd45b0c301d6aadf61b683dce761e15c07365945a2f4fde0a2"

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
