cask "macusb" do
  version "2.7"
  sha256 "9b35b5fdee9e869dfcb21764483f029e4e4acd099da2256750ff196e68a3e80a"

  url "https://github.com/Kruszoneq/macUSB/releases/download/v#{version}/macUSB.#{version}.dmg"
  name "macUSB"
  desc "Tool to create bootable USB installers"
  homepage "https://www.macusb.app/"

  depends_on macos: :sonoma

  # The privileged helper requires the app to be installed in /Applications.
  app "macUSB.app", target: "/Applications/macUSB.app"

  uninstall quit: "com.kruszoneq.macUSB"

  zap trash: [
    "~/Library/Application Support/com.kruszoneq.macUSB",
    "~/Library/Application Support/macUSB",
    "~/Library/Caches/com.kruszoneq.macUSB",
    "~/Library/HTTPStorages/com.kruszoneq.macUSB*",
    "~/Library/Preferences/com.kruszoneq.macUSB.plist",
    "~/Library/Saved Application State/com.kruszoneq.macusb.savedState",
  ]
end
