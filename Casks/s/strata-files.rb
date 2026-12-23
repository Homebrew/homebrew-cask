cask "strata-files" do
  version "0.9.1"
  sha256 "8b1e952b4f943423528e90cd8833d08159640f5de4e6754ce559e7abbff1679a"

  url "https://github.com/cristipufu/strata-files/releases/download/v#{version}/Strata.dmg"
  name "Strata Files"
  desc "Dual-pane file manager"
  homepage "https://stratafiles.app/"

  livecheck do
    url "https://github.com/cristipufu/strata-files/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Strata Files.app"
  binary "#{appdir}/Strata Files.app/Contents/Helpers/stratafiles"

  zap trash: [
    "~/Library/Application Scripts/dev.strata.app.ArchiveService",
    "~/Library/Application Support/dev.strata.app",
    "~/Library/Caches/dev.strata.app",
    "~/Library/Caches/dev.strata.app.sparkle",
    "~/Library/Containers/dev.strata.app.ArchiveService",
    "~/Library/HTTPStorages/dev.strata.app",
    "~/Library/HTTPStorages/dev.strata.app.binarycookies",
    "~/Library/Preferences/dev.strata.app.plist",
    "~/Library/WebKit/dev.strata.app",
  ]
end
