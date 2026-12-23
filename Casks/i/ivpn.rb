cask "ivpn" do
  arch arm: "-arm64"

  version "3.17.1"
  sha256 arm:   "123e181e97c5fd661c2f24afbdbf74ec4a606146de0530211d11f40fba3a9e50",
         intel: "379d79dcee1c158d60b08924f840be780b5f8d98cb33fc9c2db5e2911a14e7ab"

  url "https://repo.ivpn.net/macos/bin/IVPN-#{version}#{arch}.dmg"
  name "IVPN"
  desc "VPN client"
  homepage "https://www.ivpn.net/en/apps-macos"

  livecheck do
    url :homepage
    regex(/href=.*?IVPN[._-]v?(\d+(?:\.\d+)+)#{arch}\.dmg/i)
  end

  auto_updates true
  depends_on macos: :monterey

  app "IVPN.app"

  uninstall_preflight_steps do
    set_ownership "IVPN.app", base: :appdir
  end

  uninstall launchctl: "net.ivpn.client.Helper",
            quit:      "net.ivpn.client.IVPN",
            delete:    [
              "/Library/Application Support/IVPN",
              "/Library/PrivilegedHelperTools/net.ivpn.client.Helper",
            ]

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.electron.ivpn-ui.sfl*",
    "~/Library/Application Support/IVPN",
    "~/Library/Preferences/com.electron.ivpn-ui.plist",
    "~/Library/Preferences/net.ivpn.client.IVPN.plist",
  ]
end
