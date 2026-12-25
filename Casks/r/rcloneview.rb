cask "rcloneview" do
  version "1.8.4"
  sha256 "5d5371e4dc8b46b9f5306b373856aa2c5592af4b650c069c76a6f05df69f574a"

  url "https://downloads.bdrive.com/rclone_view/builds/RcloneView-#{version}.dmg"
  name "RcloneView"
  desc "GUI for rclone"
  homepage "https://rcloneview.com/"

  # A sparkle feed is present in the appcast, but is not currently functional
  # https://rcloneview.com/appcast/appcast-mac.xml
  livecheck do
    url "https://rcloneview.com/src/download"
    regex(/href=.*?RcloneView[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  depends_on macos: :monterey

  app "RcloneView.app"

  zap trash: [
    "~/Documents/rcloneview_app.log",
    "~/Library/Application Support/com.bdrive.rcloneView",
    "~/Library/HTTPStorages/com.bdrive.rcloneView",
    "~/Library/Preferences/com.bdrive.rcloneView.plist",
  ]
end
