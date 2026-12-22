cask "wolai" do
  arch arm: "-arm64"

  version "2.0.10"
  sha256 arm:   "1d070602ba0c973294ffc97c5af00f7279a280187041f75fa8e2c3e1153465d7",
         intel: "d77a414f690733f3207ad14d0bac19807ad47e1bc9ddcba592652e38f930780e"

  url "https://cdn.wostatic.cn/dist/installers/wolai-#{version}#{arch}.dmg"
  name "wolai for mac"
  desc "Cloud notes"
  homepage "https://www.wolai.com/"

  livecheck do
    url "https://static2.wolai.com/dist/installers/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "wolai.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.wolai.app.sfl*",
    "~/Library/Application Support/wolai",
    "~/Library/Logs/wolai",
    "~/Library/Preferences/com.wolai.app.plist",
    "~/Library/Saved Application State/com.wolai.app.savedState",
  ]
end
