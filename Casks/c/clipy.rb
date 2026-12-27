cask "clipy" do
  version "2.0.0"
  sha256 "b0c9ea51d640ac860049a078b2db0c26fff890afa889da93d20e409d921d22e6"

  url "https://github.com/Clipy/Clipy/releases/download/#{version}/Clipy_#{version}.dmg"
  name "Clipy"
  desc "Clipboard extension app"
  homepage "https://clipy-app.com/"

  livecheck do
    url "https://clipy-app.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Clipy.app"

  uninstall quit: "com.clipy-app.Clipy"

  zap trash: [
    "~/Library/Application Support/Clipy",
    "~/Library/Application Support/com.clipy-app.Clipy",
    "~/Library/Caches/com.clipy-app.Clipy",
    "~/Library/Caches/com.crashlytics.data/com.clipy-app.Clipy",
    "~/Library/Caches/io.fabric.sdk.mac.data/com.clipy-app.Clipy",
    "~/Library/Cookies/com.clipy-app.Clipy.binarycookies",
    "~/Library/HTTPStorages/com.clipy-app.Clipy",
    "~/Library/Preferences/com.clipy-app.Clipy.plist",
  ]
end
