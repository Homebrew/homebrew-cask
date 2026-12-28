cask "claudoscope" do
  version "1.6.1"
  sha256 "720e4d8daf5a083f76b97b92824c59c1d1acb6345c9414716919853914a80d00"

  url "https://github.com/cordwainersmith/Claudoscope/releases/download/v#{version}/Claudoscope.dmg"
  name "Claudoscope"
  desc "Menu bar dashboard for Claude Code sessions"
  homepage "https://claudoscope.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Claudoscope.app"

  uninstall quit: "com.claudoscope.app"

  zap trash: [
    "~/Library/Application Support/Claudoscope",
    "~/Library/Caches/com.claudoscope.app",
    "~/Library/HTTPStorages/com.claudoscope.app",
    "~/Library/Preferences/com.claudoscope.app.plist",
  ]
end
