cask "rex-app" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.0,2275"
  sha256 arm:   "c34b74e98ccdbeb318945534f23cb49330d9a45a3ec4d7e5d71f5db12479ab62",
         intel: "af3cbe5069a4a956ef8fd737763fd0913e190f51d84b65ce5a6b8c8c65fbbcd9"

  url "https://blob.superlogical.com/public/rex-app/stable-#{arch}/Rex-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Rex"
  desc "Terminal multiplexer with persistent sessions"
  homepage "https://www.superlogical.com/rex"

  livecheck do
    url "https://dl.superlogical.com/public/rex-app/stable-#{arch}/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  conflicts_with cask: "rex-app@snapshot"
  depends_on macos: :sequoia

  app "Rex.app"
  binary "#{appdir}/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex"
  generate_completions_from_executable "#{HOMEBREW_PREFIX}/bin/rex", "completion"

  uninstall quit: "com.superlogical.rex"

  zap launchctl: "com.superlogical.rex.server.*",
      trash:     [
        "~/.config/rex",
        "~/Library/Application Support/com.superlogical.rex",
        "~/Library/Application Support/rex",
        "~/Library/Caches/com.superlogical.rex",
        "~/Library/HTTPStorages/com.superlogical.rex",
        "~/Library/Preferences/com.superlogical.rex.plist",
      ]
end
