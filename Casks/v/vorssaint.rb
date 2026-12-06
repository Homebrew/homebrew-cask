cask "vorssaint" do
  version "3.4.6"
  sha256 "38adcdfd768502cf14b926eff73c5be1b8c41b5c008ef9f0ce086204f86169de"

  url "https://github.com/vorssaint/vorssaint-utils/releases/download/v#{version}/Vorssaint-#{version}.dmg"
  name "Vorssaint"
  desc "Menu bar toolkit with keep-awake, system monitor and volume mixer"
  homepage "https://github.com/vorssaint/vorssaint-utils"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Vorssaint.app"

  uninstall quit: "com.vorssaint.utils"

  zap trash: [
    "~/Library/Application Scripts/com.vorssaint.utils.finder-new-file",
    "~/Library/Application Support/com.vorssaint.utils",
    "~/Library/Caches/com.vorssaint.utils",
    "~/Library/Containers/com.vorssaint.utils.finder-new-file",
    "~/Library/HTTPStorages/com.vorssaint.utils",
    "~/Library/Preferences/com.vorssaint.utils*.plist",
    "~/Library/Saved Application State/com.vorssaint.utils.savedState",
  ]
end
