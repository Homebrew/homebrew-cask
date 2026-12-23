cask "threema@beta" do
  arch arm: "arm64", intel: "x64"

  version "2.0-beta68"
  sha256 arm:   "d1e72214d098e45844099b96386528b4dcf793c11aaa1a09ff13041d9ba9b5a5",
         intel: "bfb730262b646d79595ec3c8bebb4633b4f9b6c36a71490f5591b177955cd4e1"

  url "https://releases.threema.ch/desktop/#{version}/threema-desktop-v#{version}-macos-#{arch}.dmg"
  name "Threema"
  desc "End-to-end encrypted instant messaging application"
  homepage "https://threema.ch/download-md"

  livecheck do
    url "https://releases.threema.ch/desktop/latest-version-consumer-macos.json"
    strategy :json do |json|
      json.dig("latestVersion", "version")
    end
  end

  depends_on macos: :ventura

  app "Threema Beta.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ch.threema.threema-desktop.sfl*",
    "~/Library/Application Support/ThreemaDesktop",
    "~/Library/Preferences/ch.threema.threema-desktop.plist",
    "~/Library/Saved Application State/ch.threema.threema-desktop.savedState",
  ]
end
