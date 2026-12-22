cask "strawberry" do
  arch arm: "arm64", intel: "x64"

  version "1.1.8"
  sha256 arm:   "e3dbd031464db3e5f75ac0ce5be8ff565a7174a49be59e798c6869cec0c798ce",
         intel: "0d10f586ef1d6ac6e360da4c4c39af9e75f9bd4c047a588f7bc0e98d7b110f7a"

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
