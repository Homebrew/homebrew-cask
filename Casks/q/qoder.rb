cask "qoder" do
  arch arm: "arm64", intel: "x64"

  version "0.6.8"
  sha256 arm:   "30e04d5f98f5827d32c90380d0de74b291c5b963b5f22268353e2feee8cd142d",
         intel: "4e60dccc5e85917c5d91078440bd452f402f1c0fe85ebcaa1e29bbd30242d71c"

  url "https://download.qoder.com/qoder-app/releases/#{version}/Qoder-mac-#{arch}.zip"
  name "Qoder"
  desc "Agentic coding platform"
  homepage "https://qoder.com/"

  livecheck do
    url "https://download.qoder.com/qoder-app/releases/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "Qoder.app"

  uninstall quit: "com.qoder.app"

  zap trash: [
    "~/.qoder",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.qoder.app.sfl*",
    "~/Library/Application Support/com.qoder.app.stable",
    "~/Library/Preferences/com.qoder.app.plist",
  ]
end
