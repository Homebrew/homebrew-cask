cask "rex-app" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.1,2429"
  sha256 arm:   "cc238bab7283b756937d3af2b960f61fd894b4ac36c20d9b585e3a0cc0c07f05",
         intel: "00e9f271051a77cf4d38fd8e4d16395b5358139e8876c26e05d9c5213515873e"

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
