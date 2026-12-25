cask "strata-files" do
  version "0.9.2"
  sha256 "34f8b427d7d21917a9012d0ef2e65f3d04b48044dae578122b77fc59de64d558"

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
