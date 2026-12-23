cask "ghost-downloader" do
  arch arm: "arm64", intel: "x86_64"

  version "4.7.0"
  sha256 arm:   "f0778ae7e9e3d5d4b96e71a798e41436b1d9c2b3450d284dadcfdf55eb4254d3",
         intel: "dead3962341c877b7a28669c0cbfddd18a1754af664688c05b90565c8ce45694"

  url "https://github.com/XiaoYouChR/Ghost-Downloader-3/releases/download/v#{version}/Ghost-Downloader-v#{version}-macOS-#{arch}.dmg"
  name "Ghost Downloader"
  desc "Cross-platform multithreaded download manager"
  homepage "https://gd.xychr.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Ghost Downloader.app"

  uninstall quit: [
    "com.xychr.ghostdownloader",
    "io.github.xiaoyouchr.GhostDownloader",
  ]

  zap trash: [
    "~/Library/Application Support/GhostDownloader",
    "~/Library/Preferences/io.github.xiaoyouchr.GhostDownloader.plist",
  ]
end
