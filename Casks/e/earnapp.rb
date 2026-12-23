cask "earnapp" do
  version "1.765.291"
  sha256 "26a5c54e4ba1cc659e16124cc082d4206d234a9ac43acd08a6d6d870f19a2d91"

  url "https://cdn4.hola.org/static/earnapp-macos-#{version}.pkg"
  name "EarnApp"
  desc "Monetize unused internet bandwidth"
  homepage "https://earnapp.com/"

  livecheck do
    url "https://client.earnapp.com/versions.json"
    strategy :json do |json|
      json["mac"]
    end
  end

  depends_on :macos

  pkg "earnapp-macos-#{version}.pkg"

  uninstall launchctl: "com.earnapp.launcher",
            quit:      [
              "com.earnapp",
              "io.luminati.sdk.net-updater",
              "io.luminati.sdk.net-updater-launcher",
            ],
            pkgutil:   [
              "com.earnapp.installer",
              "com.pkg.(null)",
            ]

  zap trash: [
    "~/Library/Application Scripts/com.earnapp.launcher",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.earnapp.launcher.sfl*",
    "~/Library/Application Support/com.earnapp",
    "~/Library/Application Support/EarnApp_Data",
    "~/Library/Caches/com.earnapp",
    "~/Library/Containers/com.earnapp.launcher",
    "~/Library/HTTPStorages/com.earnapp*",
    "~/Library/Preferences/com.earnapp.brdsdk.shared.plist",
    "~/Library/Preferences/com.earnapp.perr.plist",
    "~/Library/Preferences/com.earnapp.perr_once.plist",
    "~/Library/Preferences/com.earnapp.plist",
  ]
end
