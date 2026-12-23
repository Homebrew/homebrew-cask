cask "qoder-cn" do
  arch arm: "arm64", intel: "x64"

  version "0.6.11"
  sha256 arm:   "e4c3bf1f613a04572b3ec802520b8ebb5ebf7769b00d3b84e917275ba8b0a24d",
         intel: "3b2ffc6b3ce0f603f921598437e2ed255566738d6052abf31f79286a681e6949"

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
