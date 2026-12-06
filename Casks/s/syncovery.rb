cask "syncovery" do
  arch arm: "-Apple", intel: "-Intel"

  version "12.11.5"
  sha256 arm:   "2e80511842dcd7df974f8d7eb914ea48f6cbc841c35cc451e6149e59c80b3bb8",
         intel: "6b228c5fb4fe0164e1a40e0f93e4623f99e8c30d9a7103acf8ab2eb69c2aa18c"

  url "https://www.syncovery.com/release/SyncoveryMac#{version}#{arch}.dmg"
  name "Syncovery"
  desc "File synchronisation and backup software"
  homepage "https://www.syncovery.com/"

  livecheck do
    url "https://www.syncovery.com/download/mac/"
    regex(%r{href=.*?/SyncoveryMac[._-]?v?(\d+(?:\.\d+)+[a-z]?)#{arch}\.dmg}i)
  end

  depends_on :macos

  pkg "SyncoveryMac (double-click to install).pkg"

  uninstall pkgutil: "com.company.Syncovery*",
            delete:  "/Applications/Syncovery.app"

  zap trash: [
    "~/Library/Application Support/Syncovery",
    "~/Library/Logs/Syncovery",
    "~/Library/Preferences/Syncovery",
    "~/Library/Preferences/Syncovery.ini",
    "~/Library/Saved Application State/com.company.Syncovery.savedState",
  ]
end
