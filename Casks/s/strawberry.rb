cask "strawberry" do
  arch arm: "arm64", intel: "x64"

  version "1.1.3"
  sha256 arm:   "e5b00128f878f4a377513c47fa04eb941b7dbe45c7aa48e83284c5a6a9ba6317",
         intel: "af9eda424740dd0a2336d0e295f0978218176d01d6a87b7797f8dcbd032a125e"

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
