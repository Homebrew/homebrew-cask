cask "vibeproxy" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.416"
  sha256 arm:   "abb98ec7b0adb44c6dc0bf785efdc943cdcce79502be5060ced06a4b79716e85",
         intel: "7a826a7f4e7ef4a906e0ec0202a0c967b74277403a47f00012d64b045f6c1d7f"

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
