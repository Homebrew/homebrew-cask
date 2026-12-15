cask "strawberry" do
  arch arm: "arm64", intel: "x64"

  version "1.1.7"
  sha256 arm:   "399fb14dbfef2f12ea5c605f2071534206138d2341f10dc0de75c8d25b9af4a5",
         intel: "58f6529246375597ff2db246b8ce5289a236a65d8ff7ccd30f20ca7659df27a3"

  url "https://strawberrybucket.com/strawberry-#{version}-#{arch}.dmg"
  name "Strawberry"
  desc "AI-powered web browser"
  homepage "https://strawberrybrowser.com/"

  livecheck do
    url "https://strawberrybucket.com/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Strawberry.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.mirror-browser.sfl*",
    "~/Library/Application Support/strawberry",
    "~/Library/Preferences/com.mirror-browser.plist",
  ]
end
