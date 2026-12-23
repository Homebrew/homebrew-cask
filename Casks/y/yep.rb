cask "yep" do
  version "5.0.4"
  sha256 :no_check

  url "https://static.ironicsoftware.com/downloads/Yep.zip"
  name "Yep"
  desc "Document manager"
  homepage "https://www.ironicsoftware.com/yep/"

  livecheck do
    url "https://static.ironicsoftware.com/downloads/yep#{version.major}.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Yep.app"

  uninstall quit: "com.ironic.yep#{version.major}"

  zap trash: [
    "~/Library/Application Support/com.ironic.yep#{version.major}",
    "~/Library/Application Support/Yep",
    "~/Library/Caches/com.ironic.yep#{version.major}",
    "~/Library/HTTPStorages/com.ironic.yep#{version.major}",
    "~/Library/Preferences/com.ironic.yep#{version.major}.plist",
    "~/Library/Saved Application State/com.ironic.yep#{version.major}.savedState",
  ]
end
