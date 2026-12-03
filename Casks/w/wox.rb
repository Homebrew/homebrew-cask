cask "wox" do
  arch arm: "arm64", intel: "amd64"

  version "2.5.1"
  sha256 arm:   "7d18207c5ec0976360cd407a87f28d1c3314b7a8c7a6116e9324c53412421a19",
         intel: "eb8e29f7b489925633cafb69f2e4be52807cb860981913b516c84a5c6c3960ab"

  url "https://github.com/Wox-launcher/Wox/releases/download/v#{version}/wox-mac-#{arch}.dmg"
  name "Wox"
  desc "Launcher tool"
  homepage "https://github.com/Wox-launcher/Wox"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :monterey

  app "Wox.app"

  zap trash: [
    "~/.wox",
    "~/Library/Preferences/com.github.wox.plist",
  ]
end
