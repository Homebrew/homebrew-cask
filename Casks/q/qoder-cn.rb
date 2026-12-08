cask "qoder-cn" do
  arch arm: "arm64", intel: "x64"

  version "0.6.6"
  sha256 arm:   "2b4fdfa69222c6d5249a20b66bd85b3d816caee4a73f73e59412330e4fcf50bb",
         intel: "16e3c3f3bc57171ac57e9c7efb1f3fea0e9b60db2fdc87390d9edf9d75db6cd1"

  url "https://static.qoder.com.cn/qoder-app/releases/#{version}/Qoder-CN-mac-#{arch}.zip"
  name "Qoder CN"
  desc "Agentic coding platform (China edition)"
  homepage "https://qoder.cn/"

  livecheck do
    url "https://static.qoder.com.cn/qoder-app/releases/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "Qoder CN.app"

  uninstall quit: "com.qodercn.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.qodercn.app.sfl*",
    "~/Library/Application Support/com.qodercn.app.stable",
    "~/Library/Application Support/CrashReporter/Qoder CN_*.plist",
    "~/Library/Caches/com.qodercn.app",
    "~/Library/Caches/com.qodercn.app.ShipIt",
    "~/Library/Caches/qoder-cn-updater",
    "~/Library/HTTPStorages/com.qodercn.app",
    "~/Library/Preferences/ByHost/com.qodercn.app.ShipIt.*.plist",
    "~/Library/Preferences/com.qodercn.app.plist",
    "~/Library/Saved Application State/com.qodercn.app.savedState",
  ], rmdir: "~/.qoder-cn"
end
