cask "vibeproxy" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.414"
  sha256 arm:   "a22a28ca7ccb03c21b1f950ebb639b840462f4bd4551192ceba0bc918087b0a9",
         intel: "5bb8b977e96efb66e74709a7b2abfe5711c73fe187087a586f4097dd77fe7ac3"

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
