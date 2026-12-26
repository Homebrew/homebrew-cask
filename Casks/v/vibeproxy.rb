cask "vibeproxy" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.409"
  sha256 arm:   "3fcace434df93fed85b2c571975321b03c8757a7b1e6059bc31a18d69aee93a3",
         intel: "731b0b5c9de77daf32231a3c7e147773597a245ccdf20699f093c36eda21dcd6"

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
