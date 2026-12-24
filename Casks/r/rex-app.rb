cask "rex-app" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.2,2522"
  sha256 arm:   "cf0828390391bf631e5b3624ac1f8e7a3936a741164aa8d5bada913a9cec36d4",
         intel: "e9d5ebac0163cb152cc0712008d9e4dfa8ca7f5bc26361191b4fddeb70524680"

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

  uninstall launchctl: "com.superlogical.rex.server.*",
            quit:      "com.superlogical.rex"

  zap trash: [
    "~/.config/rex",
    "~/Library/Application Support/com.superlogical.rex",
    "~/Library/Application Support/rex",
    "~/Library/Caches/com.superlogical.rex",
    "~/Library/HTTPStorages/com.superlogical.rex",
    "~/Library/Preferences/com.superlogical.rex.plist",
  ]
end
