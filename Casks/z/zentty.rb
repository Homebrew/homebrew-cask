cask "zentty" do
  version "0.6.2"
  sha256 "cf74a3aab82d0094bc46d89d16e77abf3efc8a5385b56301d40cd7dd7863ac46"

  url "https://github.com/dedene/zentty/releases/download/v#{version}/Zentty.dmg"
  name "Zentty"
  desc "Terminal for agent-driven development"
  homepage "https://zentty.org/"

  livecheck do
    url "https://releases.zentty.org/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Zentty.app"
  binary "#{appdir}/Zentty.app/Contents/Resources/bin/shared/zentty"

  uninstall quit: "be.zenjoy.zentty"

  zap trash: [
    "~/.config/zentty",
    "~/Library/Application Support/Zentty",
    "~/Library/Caches/be.zenjoy.zentty",
    "~/Library/HTTPStorages/be.zenjoy.zentty",
    "~/Library/Preferences/be.zenjoy.zentty.plist",
    "~/Library/Saved Application State/be.zenjoy.zentty.savedState",
  ]
end
