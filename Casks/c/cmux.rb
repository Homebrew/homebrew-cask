cask "cmux" do
  version "0.65.2.2"
  sha256 "18e8848e19d4e08ff0aefb30f180fdb3eafb3f32f0b361394351a58e505d397f"

  url "https://github.com/manaflow-ai/cmux/releases/download/v#{version}/cmux-macos.dmg"
  name "cmux"
  desc "Ghostty-based terminal with vertical tabs and notifications for AI coding agents"
  homepage "https://www.cmux.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "cmux.app"
  binary "#{appdir}/cmux.app/Contents/Resources/bin/cmux"

  uninstall launchctl: "application.com.cmuxterm.cua.*",
            quit:      "com.cmuxterm.app"

  zap trash: [
    "~/.cmux",
    "~/.cmuxterm",
    "~/.config/cmux",
    "~/Library/Application Scripts/com.cmuxterm.app.share",
    "~/Library/Application Support/cmux",
    "~/Library/Application Support/com.cmuxterm.app",
    "~/Library/Caches/cmux",
    "~/Library/Caches/cmux-home",
    "~/Library/Caches/com.cmuxterm.app",
    "~/Library/Caches/SentryCrash/cmux",
    "~/Library/Containers/com.cmuxterm.app.share",
    "~/Library/HTTPStorages/com.cmuxterm.app",
    "~/Library/HTTPStorages/com.cmuxterm.app.binarycookies",
    "~/Library/Logs/cmux-focus.log",
    "~/Library/Logs/cmux-update.log",
    "~/Library/Logs/com.cmuxterm.app",
    "~/Library/Preferences/com.cmuxterm.app.plist",
    "~/Library/WebKit/com.cmuxterm.app",
  ]
end
