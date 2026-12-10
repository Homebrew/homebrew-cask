cask "ntfstool" do
  version "5.1.3.2"
  sha256 "fd0504fab75fc6c353ca1f3b0284f3be25e79e1afd04be9f76e09761fb1314f9"

  url "https://store.ntfstool.com/NTFSToolPro_#{version}.dmg"
  name "NTFSTool Pro"
  desc "Utility that provides NTFS read and write support"
  homepage "https://ntfstool.com/"

  livecheck do
    url "https://ntfstool.com/auth.php?action=brew"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "NTFSTool Pro.app"

  uninstall launchctl: [
              "com.ntfstool.pro.automount",
              "com.ntfstool.pro.helper",
              "com.ntfstool.pro.wake",
            ],
            quit:      "com.ntfstool.pro",
            pkgutil:   "org.fuse-t.*",
            delete:    [
              "/Library/LaunchDaemons/com.ntfstool.pro.helper.plist",
              "/Library/PrivilegedHelperTools/com.ntfstool.pro.tools",
              "/Library/PrivilegedHelperTools/NTFSTool Pro Helper",
              "/Library/PrivilegedHelperTools/NTFSTool Pro",
            ]

  zap trash: [
    "/Library/Application Support/NTFSTool Pro",
    "/Library/Logs/NTFSTool Pro",
    "~/Library/Application Scripts/com.ntfstool.pro.fskit",
    "~/Library/Application Scripts/JHJET42HR6.com.ntfstool.pro",
    "~/Library/Application Support/NTFSTool Pro",
    "~/Library/Containers/com.ntfstool.pro.fskit",
    "~/Library/Group Containers/JHJET42HR6.com.ntfstool.pro",
    "~/Library/LaunchAgents/com.ntfstool.pro.automount.plist",
    "~/Library/Logs/NTFSTool Pro",
    "~/Library/Preferences/com.ntfstool.pro.plist",
  ]
end
