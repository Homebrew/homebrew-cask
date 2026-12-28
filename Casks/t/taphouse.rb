cask "taphouse" do
  version "1.7.0.2"
  sha256 "60f20c1f4e0fd8855ab8558094a20fe5e6ac122d901a811833e6cdc0bff22a68"

  url "https://taphouse.multimodalsolutions.gr/downloads/Taphouse-#{version}.dmg"
  name "Taphouse"
  desc "Native GUI for Homebrew package management"
  homepage "https://taphouse.multimodalsolutions.gr/"

  livecheck do
    url "https://taphouse.multimodalsolutions.gr/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Taphouse.app"

  uninstall quit: "com.multimodalsolutions.taphouse"

  zap trash: [
    "~/Library/Application Scripts/com.multimodalsolutions.taphouse.widget",
    "~/Library/Application Scripts/group.com.multimodalsolutions.taphouse",
    "~/Library/Application Support/Taphouse",
    "~/Library/Caches/com.multimodalsolutions.taphouse",
    "~/Library/Caches/Taphouse",
    "~/Library/Containers/com.multimodalsolutions.taphouse.widget",
    "~/Library/Group Containers/group.com.multimodalsolutions.taphouse",
    "~/Library/HTTPStorages/com.multimodalsolutions.taphouse",
    "~/Library/Preferences/com.multimodalsolutions.taphouse.plist",
  ]
end
