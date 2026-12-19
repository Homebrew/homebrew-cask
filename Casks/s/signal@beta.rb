cask "signal@beta" do
  arch arm: "arm64", intel: "x64"

  version "8.40.0-beta.4"
  sha256 arm:   "6e8d07c807cf77b3102bcb01f44ff26f49c0c337975cf10d4000481898018c02",
         intel: "224019588862afc6b27cc94d386d9a408294f9e8b739cbaf1f9f20da1c64baaa"

  url "https://updates.signal.org/desktop/signal-desktop-beta-mac-#{arch}-#{version}.zip"
  name "Signal Beta"
  desc "Instant messaging application focusing on security"
  homepage "https://signal.org/"

  livecheck do
    url "https://updates.signal.org/desktop/beta-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Signal Beta.app"

  uninstall launchctl: "org.whispersystems.signal-desktop-beta.ShipIt",
            quit:      "org.whispersystems.signal-desktop-beta"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.whispersystems.signal-desktop-beta.sfl*",
    "~/Library/Application Support/Signal Beta",
    "~/Library/Application Support/Signal",
    "~/Library/Caches/org.whispersystems.signal-desktop-beta.ShipIt",
    "~/Library/Preferences/ByHost/org.whispersystems.signal-desktop-beta.ShipIt.*.plist",
    "~/Library/Preferences/org.whispersystems.signal-desktop-beta.plist",
    "~/Library/Preferences/org.whispersystems.signal-desktop.helper.plist",
    "~/Library/Preferences/org.whispersystems.signal-desktop.plist",
    "~/Library/Saved Application State/org.whispersystems.signal-desktop.savedState",
  ]
end
