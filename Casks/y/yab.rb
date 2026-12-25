cask "yab" do
  version "0.66.0,202612221926"
  sha256 "42f2e039fe6bdd942030103178474deb3a2e862fccf7f51d1c62b5d6b647176b"

  url "https://8hauzhgbhxiipn9a.public.blob.vercel-storage.com/releases/yab-#{version.csv.first}-#{version.csv.second}.zip"
  name "Yab"
  name "Yet Another Browser"
  desc "Web browser with built-in AI agents"
  homepage "https://yetanotherbrowser.com/"

  livecheck do
    url "https://yetanotherbrowser.com/appcast.json"
    strategy :json do |json|
      "#{json["version"]},#{json["build"]}"
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "yab.app"
  command_wrapper "yab",
                  executable: "#{appdir}/yab.app/Contents/MacOS/yab",
                  env:        { "YAB_CLI" => "1" }

  uninstall launchctl: [
              "dev.serafim.fast.mail-later",
              "dev.serafim.fast.updater",
            ],
            quit:      "dev.serafim.fast"

  zap trash: [
    "~/Library/Application Support/Yab",
    "~/Library/Caches/dev.serafim.fast",
    "~/Library/Caches/Yab",
    "~/Library/HTTPStorages/dev.serafim.fast",
    "~/Library/HTTPStorages/dev.serafim.fast.binarycookies",
    "~/Library/Preferences/ByHost/com.apple.controlcenter.displayablemenuextras.*.plist",
    "~/Library/Preferences/dev.serafim.fast.plist",
    "~/Library/Saved Application State/dev.serafim.fast.savedState",
    "~/Library/WebKit/dev.serafim.fast",
  ]
end
