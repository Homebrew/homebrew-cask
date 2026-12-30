cask "qoder" do
  arch arm: "arm64", intel: "x64"

  version "0.6.13"
  sha256 arm:   "504c66d5f7d6e7667d0d54b7d03cfab030e4420a802ae400c8cb1049a02ba0f0",
         intel: "2b9c90a249e85c82d30724a9b46af448bb8a11e646c3d4e66e6ed0a4a16c84d9"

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
