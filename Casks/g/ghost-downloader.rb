cask "ghost-downloader" do
  arch arm: "arm64", intel: "x86_64"

  version "4.6.3"
  sha256 arm:   "323e3c2e4b72212c5b888ec1f49349432f15268a3cdbbf4af0874a506fc56479",
         intel: "66c3ef6737654c0b4c8a34ed0b870f91564a04ef689d8e5c440e7c8b77767d54"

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
