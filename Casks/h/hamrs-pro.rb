cask "hamrs-pro" do
  arch arm: "arm64", intel: "x64"

  version "2.54.0"
  sha256 arm:   "71cba57a89df2ef7f53f9df5d050940f6fae335c3f77c5b37a7648622acbc5c8",
         intel: "36c503aea35c2ef7a018aa2603e1e583a37d7af3a59bbfa267a0c68f9eb3256e"

  url "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-#{version}-mac-#{arch}.dmg"
  name "HAMRS Pro"
  desc "Portable logger"
  homepage "https://hamrs.app/"

  livecheck do
    url "https://hamrs-dist.s3.amazonaws.com/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on :macos

  app "HAMRS Pro.app"

  uninstall quit: "app.hamrs.pro"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.hamrs.pro.sfl*",
    "~/Library/Application Support/hamrs-pro",
    "~/Library/Logs/hamrs-pro",
    "~/Library/Preferences/app.hamrs.pro.plist",
  ]
end
