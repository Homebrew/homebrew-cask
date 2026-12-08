cask "luxury-yacht" do
  arch arm: "arm64", intel: "amd64"

  version "2.13.0"
  sha256 arm:   "97c3efca36e1fc67f1c4260c830ce9bd284541d3381f4208d416c3455881dc9a",
         intel: "d2aa4e1d3d834b03520dc0d06e236b75ed9c9cad189416e261e1cd2e24d99719"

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
