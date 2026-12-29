cask "luxury-yacht" do
  arch arm: "arm64", intel: "amd64"

  version "2.15.1"
  sha256 arm:   "df3ab61b58a5b47fb4097a4eeea9a44947521d69e8383c1badbe713ca7e9b7d7",
         intel: "a5dde182d914a4a11a6133af4bac03a02bb7837781e3c4dd5d23a3f625bc0bab"

  url "https://github.com/luxury-yacht/app/releases/download/v#{version}/luxury-yacht-v#{version}-macos-#{arch}.dmg"
  name "Luxury Yacht"
  desc "Desktop app for managing Kubernetes clusters"
  homepage "https://luxury-yacht.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Luxury Yacht.app"

  zap trash: [
    "~/Library/Application Support/luxury-yacht",
    "~/Library/Caches/app.luxury-yacht.desktop",
    "~/Library/Caches/com.wails.luxury-yacht",
    "~/Library/Preferences/com.wails.luxury-yacht.plist",
    "~/Library/WebKit/app.luxury-yacht.desktop",
    "~/Library/WebKit/com.wails.luxury-yacht",
  ]
end
