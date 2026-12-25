cask "jlcone" do
  arch arm: "arm64", intel: "x64"

  version "1.0.75"
  sha256 arm:   "f7011a0a20404f8ffeed0d223c9a53f6a4be4f49a52b99a65bbdaec4a8c4f3a0",
         intel: "d5d7686b17d1e93ff0c3e3001367499d06ec2cf3f8c6055aeebe553a7a784fa5"

  url "https://rs.jlcone.com/static/APP/app_version/jlcone-#{version}-#{arch}.dmg"
  name "JLCONE"
  desc "Desktop client for JLCPCB quoting, ordering and order tracking"
  homepage "https://jlcone.com/download"

  livecheck do
    url "https://rs.jlcone.com/static/APP/app_version/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on :macos

  app "JLCONE.app"

  uninstall quit:       "com.jlcpcb.www",
            login_item: "JLCONE"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.jlcpcb.www.sfl*",
    "~/Library/Application Support/jlcone",
    "~/Library/Caches/com.jlcpcb.www.ShipIt",
    "~/Library/Caches/jlcone-updater",
    "~/Library/Preferences/com.jlcpcb.www.plist",
  ]
end
