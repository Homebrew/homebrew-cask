cask "qoder-cn" do
  arch arm: "arm64", intel: "x64"

  version "0.6.13"
  sha256 arm:   "1f94f3ad247a83a841884e1bb236e036600e39ed49401c46fb73ccd6a3a41d72",
         intel: "18ea8ea2552b98b5ef5e830be35f3f9da0a176edea9525fc2b2f98b7735bbe2c"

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
