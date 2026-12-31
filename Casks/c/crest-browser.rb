cask "crest-browser" do
  version "0.14.138"
  sha256 "3f2a55de65977a6ed3580a67853a4fde26965abd0303657cfc5ffdd6fabc4ecf"

  url "https://github.com/crest-browser/Crest/releases/download/v#{version}/Installer-Crest-#{version}.dmg"
  name "Crest"
  desc "Open-source web browser"
  homepage "https://crestbrowser.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "crest"
  depends_on macos: :sequoia

  app "Crest.app"

  zap trash: [
    "~/Library/Application Scripts/com.zack40x.crest.safari",
    "~/Library/Application Scripts/SA6A94K2Y4.com.zack40x.crest",
    "~/Library/Application Support/Crest",
    "~/Library/Caches/com.pauldavis.crest",
    "~/Library/Caches/Crest",
    "~/Library/Containers/com.zack40x.crest.safari",
    "~/Library/Group Containers/SA6A94K2Y4.com.zack40x.crest",
    "~/Library/HTTPStorages/com.pauldavis.crest",
    "~/Library/Preferences/com.pauldavis.crest.plist",
    "~/Library/Preferences/com.pauldavis.crest.sync-journal.plist",
    "~/Library/WebKit/com.pauldavis.crest",
  ]
end
