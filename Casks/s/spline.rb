cask "spline" do
  arch arm: "arm64", intel: "x64"

  version "0.20.53"
  sha256 arm:   "938edfc0731e1d2dc1eb14ca167ed7df9cd7fad1c1f6e90d3acfcf1ab6773be9",
         intel: "36f1abcad0a9c4a45b7f07550404877f112edbe50774ccbcf8fa631c931d5047"

  url "https://ejtmihpcmqboccdhutyk.supabase.co/storage/v1/object/public/desktop-releases/Spline-#{version}-#{arch}.mac.zip"
  name "Spline"
  desc "Design and collaborate in 3D"
  homepage "https://spline.design/"

  livecheck do
    url "https://ejtmihpcmqboccdhutyk.supabase.co/storage/v1/object/public/desktop-releases/latest-mac.yml"
    strategy :electron_builder
  end

  depends_on macos: :monterey

  app "Spline.app"

  uninstall launchctl: "com.design.spline.ShipIt"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.design.spline.sfl*",
    "~/Library/Application Support/Spline",
    "~/Library/Logs/Spline",
    "~/Library/Preferences/com.design.spline.plist",
  ]
end
