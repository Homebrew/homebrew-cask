cask "dynobase" do
  arch arm: "arm64", intel: "x64"

  version "3.1.0"
  sha256 arm:   "57500cb4fb96786b48b47899511351746ae90cad71d0bc671a29cf6f9b9896fb",
         intel: "9df0e4f4aff3eb649adb44db9e567d3ad39f5798ead23267e38aa6ce3243ee4e"

  url "https://builds.dynobase.dev/releases/#{version}/Dynobase-#{version}-#{arch}.dmg"
  name "Dynobase"
  desc "GUI Client for DynamoDB"
  homepage "https://dynobase.dev/"

  livecheck do
    url "https://builds.dynobase.dev/latest-mac.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :monterey

  app "Dynobase.app"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.todesktop.220811zswf4aj4x.sfl*",
        "~/Library/Application Support/dynobase",
        "~/Library/Logs/Dynobase",
        "~/Library/Preferences/com.todesktop.220811zswf4aj4x.plist",
        "~/Library/Saved Application State/com.rwilinski.dynobase.savedState",
      ],
      rmdir: "~/.dynobase"
end
