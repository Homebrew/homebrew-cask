cask "foqos" do
  version "0.1.7"
  sha256 "d212bdb1be37ec4998149631b8e1951b51a3e61963a0531e8e9f00a91b6fef3d"

  url "https://github.com/awaseem/foqos/releases/download/mac-v#{version}/Foqos-for-Mac-#{version}.dmg"
  name "Foqos"
  desc "Website blocker synced with the Foqos iPhone app"
  homepage "https://www.foqos.app/mac.html"

  livecheck do
    url "https://raw.githubusercontent.com/awaseem/foqos/main/appcast-macos.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Foqos for Mac.app"

  uninstall quit: "dev.ambitionsoftware.foqos.mac"

  # The app installs a system extension that cannot be removed systematically at this time.
  # After the limitation is removed,
  # `systemextensionsctl uninstall YR54789JNV "dev.ambitionsoftware.foqos.mac.filter"`
  # could be used to uninstall the extension.
  zap trash: [
    "~/Library/Application Scripts/dev.ambitionsoftware.foqos.mac",
    "~/Library/Containers/dev.ambitionsoftware.foqos.mac",
  ]
end
