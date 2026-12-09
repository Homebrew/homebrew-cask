cask "linkandroid" do
  arch arm: "arm64", intel: "x64"

  version "2.7.0"
  sha256 arm:   "e0d891192e54ad78d6853fcb15097944c849b8aa0625f9c193409b650ea2760f",
         intel: "f09ecd269559cc0827bb84dc0dacf6663b0b04828f480d9a2d7de1c19c55e24d"

  url "https://github.com/modstart-lib/linkandroid/releases/download/v#{version}/LinkAndroid-#{version}-mac-#{arch}.dmg"
  name "LinkAndroid"
  desc "Open source android assistant"
  homepage "https://linkandroid.com/"

  depends_on macos: :ventura

  app "LinkAndroid.app"

  uninstall quit: "LinkAndroid"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/linkandroid.sfl*",
    "~/Library/Application Support/linkandroid",
    "~/Library/Preferences/LinkAndroid.plist",
    "~/Library/Saved Application State/LinkAndroid.savedState",
  ]
end
