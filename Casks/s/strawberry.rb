cask "strawberry" do
  arch arm: "arm64", intel: "x64"

  version "1.1.9"
  sha256 arm:   "1d81754161a0525919d5350bfb6a9fed7a449ac1be35e178ce8257b00fbb46e9",
         intel: "6d487b9a076af455aa6e9f1d90fe20f8814b145cd29db5c590b2b373b2847976"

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
