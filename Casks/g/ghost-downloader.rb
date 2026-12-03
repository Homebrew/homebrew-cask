cask "ghost-downloader" do
  arch arm: "arm64", intel: "x86_64"

  version "4.6.4"
  sha256 arm:   "9919ad9acd6e3929d6ad056a7a4d5949bb2acb4e54b9eb67a21a531c5253baf5",
         intel: "8b18dc22075f374ac4c701cb953e537f16dfd64b11a9a94990da0a135cf266df"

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
