cask "qoder" do
  arch arm: "arm64", intel: "x64"

  version "0.6.14"
  sha256 arm:   "8b56153d861cca6d01192795c331a7f68fceac2f71fc0d55d9fe9051c920cc8f",
         intel: "c70a6bc0b3cb52c8bdc04b2943aa17c3f03a169f5d77ec5f4cb1299dceca9291"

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
