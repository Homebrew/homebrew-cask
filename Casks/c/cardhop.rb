cask "cardhop" do
  version "2.5.3,1435"
  sha256 "7fe23cf4a0073804ae72c3b4fcd35b14111de0ff7dba35de06b72f7a1b15fa9c"

  url "https://cdn.flexibits.com/Cardhop_#{version.csv.first}_#{version.csv.second}.zip"
  name "Cardhop"
  desc "Contacts manager"
  homepage "https://flexibits.com/cardhop"

  livecheck do
    url "https://flexibits.com/cardhop/appcast.php"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :monterey

  app "Cardhop.app"

  uninstall launchctl: "com.flexibits.cardhop.mac.launcher",
            quit:      "com.flexibits.cardhop.mac"

  zap trash: [
    "~/Library/Application Scripts/85C27NK92C.com.flexibits.cardhop.mac",
    "~/Library/Application Scripts/com.flexibits.cardhop.mac",
    "~/Library/Application Scripts/com.flexibits.cardhop.mac.BluetoothDialer",
    "~/Library/Application Scripts/com.flexibits.cardhop.mac.launcher",
    "~/Library/Containers/com.flexibits.cardhop.mac",
    "~/Library/Containers/com.flexibits.cardhop.mac.BluetoothDialer",
    "~/Library/Containers/com.flexibits.cardhop.mac.launcher",
    "~/Library/Group Containers/85C27NK92C.com.flexibits.cardhop.mac",
    "~/Library/Preferences/com.flexibits.cardhop.mac.plist",
  ]
end
