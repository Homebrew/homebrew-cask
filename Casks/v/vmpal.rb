cask "vmpal" do
  version "0.143"
  sha256 "ba11f10851a63b550c984a7550152481c608185d26414b3cd7744d29fd2c248e"

  url "https://files.vmpal.com/macos/#{version}/VMPal.dmg"
  name "VMPal"
  desc "Virtual machine manager"
  homepage "https://vmpal.com/"

  livecheck do
    url "https://vmpal.com/apps/version.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "VMPal.app"
  binary "#{appdir}/VMPal.app/Contents/Helpers/VMPalMachine.app/Contents/MacOS/VMPalMachine", target: "vmpal"

  uninstall launchctl: [
              "com.tableplus.VMPal.Containers",
              "com.tableplus.VMPal.FleetKeeper",
            ],
            quit:      "com.tableplus.VMPal"

  zap trash: [
    "~/.vmpal",
    "~/Library/Application Support/VMPal Remote",
    "~/Library/Application Support/VMPal",
    "~/Library/Caches/com.tableplus.VMPal",
    "~/Library/Caches/SentryCrash/VMPal",
    "~/Library/HTTPStorages/com.tableplus.VMPal",
    "~/Library/Logs/VMPal",
    "~/Library/Preferences/com.tableplus.VMPal.plist",
  ]
end
