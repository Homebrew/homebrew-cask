cask "remote-desktop-manager" do
  version "2027.1.0.3"
  sha256 "38dc329f7c265c302dd77aed35d55ebb4a134e3a4525ed7e3e0c64652427aab6"

  url "https://cdn.devolutions.net/download/Mac/Devolutions.RemoteDesktopManager.Mac.#{version}.dmg"
  name "Remote Desktop Manager"
  desc "Centralises all remote connections on a single platform"
  homepage "https://mac.remotedesktopmanager.com/"

  livecheck do
    url "https://cdn.devolutions.net/download/Mac/RemoteDesktopManager.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Remote Desktop Manager.app"

  uninstall quit: "com.devolutions.remotedesktopmanager"

  zap trash: [
    "~/Library/Application Support/com.devolutions.remotedesktopmanager",
    "~/Library/Application Support/Remote Desktop Manager",
    "~/Library/Caches/com.devolutions.remotedesktopmanager",
    "~/Library/Preferences/com.devolutions.remotedesktopmanager.plist",
    "~/Library/Saved Application State/com.devolutions.remotedesktopmanager.savedState",
    "~/Library/WebKit/com.devolutions.remotedesktopmanager",
  ]
end
