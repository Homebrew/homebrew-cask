cask "qoder-cn" do
  arch arm: "arm64", intel: "x64"

  version "0.6.12"
  sha256 arm:   "ee9e8d4477c46ac61771ce186f90e0780865442f84fbdf84d3813f692b34b3a6",
         intel: "f62b1d98bdafdb83104a0db1e867e80b2cd1b57fbd5d1e55a4ced72da0229c29"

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
