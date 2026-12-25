cask "ghost-downloader" do
  arch arm: "arm64", intel: "x86_64"

  version "4.7.1"
  sha256 arm:   "3254bd26c3d4f352d73d94a8dc28624c1ad5d1b3f7951722bbfe84379a6f1f18",
         intel: "9fc98fc71c58e5fe4c9014d168b15c59edf06ac0180cbd62dc9e5e3971eeae4c"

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
