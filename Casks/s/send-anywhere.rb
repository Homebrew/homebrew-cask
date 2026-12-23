cask "send-anywhere" do
  version "24.6.3,1796779833"
  sha256 "14c13b80ecb7d2ddb4db6e6b490a96437d1b57dc45ef276b17bd76a6875888b4"

  url "https://update.send-anywhere.com/osx_downloads/SendAnywhere_#{version.csv.second}.dmg"
  name "Send Anywhere"
  desc "File sharing app"
  homepage "https://send-anywhere.com/"

  livecheck do
    url "https://update.send-anywhere.com/osx_downloads/latest-mac.yml"
    regex(/SendAnywhere[._-](\d+)\.dmg/i)
    strategy :electron_builder do |yaml, regex|
      yaml["files"]&.map do |item|
        match = item["url"]&.match(regex)
        next if match.blank?

        "#{yaml["version"]},#{match[1]}"
      end
    end
  end

  depends_on :macos

  app "Send Anywhere.app"

  uninstall launchctl: "com.estmob.osx.sendanywhere.loginhelper",
            quit:      "com.estmob.osx.sendanywhere"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.estmob.osx.sendanywhere.sfl*",
    "~/Library/Application Support/Send Anywhere",
    "~/Library/Logs/Send Anywhere",
    "~/Library/Preferences/com.estmob.osx.sendanywhere.plist",
  ]
end
