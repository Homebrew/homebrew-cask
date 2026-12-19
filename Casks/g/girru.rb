cask "girru" do
  arch arm: "arm64", intel: "x64"

  version "1.6.0"
  sha256 arm:   "ea40af5b16d2b92d00506ae6c561c0d2d785743a9d7452bfc04400f7d465d296",
         intel: "fc18d1ecbad1ec340ea6004d2e5e63607af73c6e713c23dd41c1a1740312b89e"

  url "https://github.com/Dpro-at/Girru/releases/download/v#{version}/Girru-#{version}-mac-#{arch}.zip"
  name "Girru"
  desc "AI desktop assistant for local or remote language models"
  homepage "https://girru.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Girru.app"

  zap trash: [
    "~/Library/Application Support/Dpro",
    "~/Library/Preferences/app.dpro.desktop.plist",
    "~/Library/Saved Application State/app.dpro.desktop.savedState",
  ]
end
