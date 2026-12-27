cask "ghost-downloader" do
  arch arm: "arm64", intel: "x86_64"

  version "4.7.3"
  sha256 arm:   "a84e14eddbb9068e8f8ccff973baaf03abb87a2f2c88250512abff23b566c238",
         intel: "8afbe8e0c2a18a3e37b8be75f31b09b07ad0659c0456d06cd1047763a0c723ad"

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
