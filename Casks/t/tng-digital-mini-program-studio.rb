cask "tng-digital-mini-program-studio" do
  arch arm: "arm64", intel: "x64"

  version "3.9.3"
  sha256 arm:   "ae211d34fe9fcfe196d44f1d6db17ebfcfc732676f9550bbd9668b8aaef227a4",
         intel: "9afaac372f7d4f1c35297915df5d47e508fb2edd504a3c9cf3f94259d4b91638"

  url "https://ide-release.marmot-cloud.com/storage/miniprogram-studio/common/#{version.major_minor}/MiniProgramStudio-#{version}-#{arch}.dmg"
  name "TnG Digital Mini Program Studio"
  desc "IDE for building mini programs"
  homepage "https://miniprogram.tngdigital.com.my/index"

  livecheck do
    skip "No reliable automated version detection available"
  end

  depends_on :macos

  app "MiniProgramStudio.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.ant.miniprogram.intl.poc.sfl*",
    "~/Library/Application Support/MiniProgramStudio",
    "~/Library/Preferences/com.ant.miniprogram.intl.poc.plist",
    "~/Library/Saved Application State/com.ant.miniprogram.intl.poc.savedState",
  ]
end
