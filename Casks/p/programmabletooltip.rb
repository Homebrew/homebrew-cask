cask "programmabletooltip" do
  arch arm: "arm64", intel: "x64"

  version "5.1.1"
  sha256 arm:   "910574c9bf19bf563f1869f474acbd3cf7b3d76a8b566414f58da21b68d184c2",
         intel: "00122898fa4183fa93925661cbf58d797b12592e6fd7b737338dba476fcb6b4e"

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
