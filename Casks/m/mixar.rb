cask "mixar" do
  version "4.6.0"
  sha256 "830a3454a720d16661bd24d6e4ded5b6158e33ceae5423a948d9746237e8e5d8"

  url "https://github.com/Mixar-AI/mixar-app/releases/download/v#{version}/Mixar-#{version}-arm64.dmg"
  name "Mixar"
  desc "AI-powered 3D creation suite"
  homepage "https://www.mixar.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Mixar.app"

  zap trash: [
    "~/Library/Application Support/Mixar",
    "~/Library/Caches/Mixar",
    "~/Library/Preferences/com.mixar.mixar.plist",
    "~/Library/Saved Application State/com.mixar.mixar.savedState",
  ],
  rmdir: "~/.mixar"
end
