cask "strawberry" do
  arch arm: "arm64", intel: "x64"

  version "1.1.5"
  sha256 arm:   "6cddd3a36a05094906f99f10762cf08e73c39ac43300e09b2ddee76515a552e9",
         intel: "1ff88ff84070f4d4a730932806b9703db9600d8a0707c5d44e6093c60686d8b5"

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
