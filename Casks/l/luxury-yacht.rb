cask "luxury-yacht" do
  arch arm: "arm64", intel: "amd64"

  version "2.12.1"
  sha256 arm:   "452b3824e6c15ff8269eb6994f91a133c9b4a1c1ba5df8e97a8beaf234d49e42",
         intel: "39ecc47f0f792da5e606a15a3f8b3f938212ac86b60da24960f907bf80d3dea7"

  url "https://github.com/luxury-yacht/app/releases/download/v#{version}/luxury-yacht-v#{version}-macos-#{arch}.dmg"
  name "Luxury Yacht"
  desc "Desktop app for managing Kubernetes clusters"
  homepage "https://luxury-yacht.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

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
