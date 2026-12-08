cask "qoder" do
  arch arm: "arm64", intel: "x64"

  version "0.6.6"
  sha256 arm:   "64e2e89d21bbe9e727c3f8e38ae6387b5e80c0710b74c7b0f233abdf790cf12e",
         intel: "306158d4fd681e5ce8f63b71be287e3b880cfe57df130ffa3061c1c4bb1a3a97"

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
