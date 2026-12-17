cask "programmabletooltip" do
  arch arm: "arm64", intel: "x64"

  version "5.2.0"
  sha256 arm:   "386d7e689a6e697206a175fbd91fcd5feb643880e3a171fd31ca33e375488d1f",
         intel: "4f772721757200e86927ba64056723ed1b8b8cb2023a1bfe7f7cf5eef6a99fe3"

  url "https://github.com/tanin47/programmable-tooltip/releases/download/v#{version}/ProgrammableTooltip-#{version}-#{arch}.dmg"
  name "Programmable Tooltip"
  desc "Tooltip with user-defined actions for text selected in any app"
  homepage "https://programmabletooltip.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "ProgrammableTooltip.app"

  zap trash: [
    "~/Library/Application Scripts/tanin.tip",
    "~/Library/Containers/tanin.tip",
  ]
end
