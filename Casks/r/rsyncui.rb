cask "rsyncui" do
  version "3.6.0"
  sha256 "89feade62f9ce5ec50eba07d081f4c09092b66e07876cb29d6dab3d12da87f00"

  url "https://github.com/rsyncOSX/RsyncUI/releases/download/v#{version}/RsyncUI.#{version}.dmg"
  name "RsyncUI"
  desc "GUI for rsync"
  homepage "https://github.com/rsyncOSX/RsyncUI"

  livecheck do
    url :url
    strategy :github_latest
  end

  no_autobump! because: :bumped_by_upstream

  depends_on macos: :sonoma

  app "RsyncUI.app"

  zap trash: [
    "~/Library/Application Scripts/no.blogspot.RsyncUI.WidgetEstimate",
    "~/Library/Caches/no.blogspot.RsyncUI",
    "~/Library/Containers/no.blogspot.RsyncUI.WidgetEstimate",
    "~/Library/HTTPStorages/no.blogspot.RsyncUI",
    "~/Library/Preferences/no.blogspot.RsyncUI.plist",
    "~/Library/Saved Application State/no.blogspot.RsyncUI.savedState",
  ]
end
