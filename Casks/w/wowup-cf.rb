cask "wowup-cf" do
  arch arm: "-arm64"

  version "2.26.0"
  sha256 arm:   "58f5f130ac39b8f152c0fd9d5260a537f4554a74e2ae86377ce0fcff4bee1d3d",
         intel: "2925ec2667464772d5c762901b5d328f479c107a3c898f4d77062dbdede308ee"

  url "https://github.com/WowUp/WowUp.CF/releases/download/v#{version}/WowUp-CF-#{version}#{arch}.dmg"
  name "WowUp-CF"
  desc "World of Warcraft addon manager"
  homepage "https://wowup.io/"

  auto_updates true
  depends_on macos: :monterey

  app "WowUp-CF.app"

  uninstall quit: "io.wowupcf.jliddev"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.wowupcf.jliddev.sfl*",
    "~/Library/Application Support/WowUp-CF",
    "~/Library/Logs/WowUp-CF",
    "~/Library/Preferences/io.wowupcf.jliddev.plist",
    "~/Library/Saved Application State/io.wowupcf.jliddev.savedState",
  ]
end
