cask "strawberry" do
  arch arm: "arm64", intel: "x64"

  version "1.1.10"
  sha256 arm:   "d2a927ebc3f48b18afe3d54a99e95c6831af22803a3c44051c7c0507aef128ae",
         intel: "aec470b915c6e7122ba18a9b7e96e18c88c02802d6933f495f7c1ea3b81b4e75"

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
