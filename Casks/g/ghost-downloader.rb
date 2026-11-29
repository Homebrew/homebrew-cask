cask "ghost-downloader" do
  arch arm: "arm64", intel: "x86_64"

  version "4.6.2"
  sha256 arm:   "1d1fadc9d9220a922acc92f0b4aeb4e9c1af242619cd3a8ba2eaa5db0721b1af",
         intel: "702234b916e005a2e3503cda3c25c0df84a3e88e4b2558ddff2a6ebc7036fb74"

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
