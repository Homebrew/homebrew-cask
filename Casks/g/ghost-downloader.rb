cask "ghost-downloader" do
  arch arm: "arm64", intel: "x86_64"

  version "4.6.6"
  sha256 arm:   "3450b5aa2397ea3c16fe9595b1577b921997051ca6c9beeeb06df4f7a3ba930d",
         intel: "c8fbf859ad434f01d5b6b28367de6f2cff4e4fd4f394241b71ac6da7a72d3779"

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
