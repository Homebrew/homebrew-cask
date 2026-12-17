cask "hamrs-pro" do
  arch arm: "arm64", intel: "x64"

  version "2.55.0"
  sha256 arm:   "c7bfaa2e0f55b0f9cc897128c466d09db8a08ee7d6b8d52a0918df86fbe88417",
         intel: "05474ab4cfd7aa4b434fdd860ee949a8a7340f14ac081b383a693ecc217933b3"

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
