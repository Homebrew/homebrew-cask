cask "ghost-downloader" do
  arch arm: "arm64", intel: "x86_64"

  version "4.6.5"
  sha256 arm:   "d45cc50214f7d6e110361135a6da9f31f8264e632abb78a48e8cb51803320f49",
         intel: "6c709cdbd38093c50a3460dd79daa979b1fb401ac9c1e57d75d223ac3fbba5c4"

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
