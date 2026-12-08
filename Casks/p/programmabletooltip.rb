cask "programmabletooltip" do
  arch arm: "arm64", intel: "x64"

  version "4.1.0"
  sha256 arm:   "3856bae6e99344860a9f8e60a75e8bbe0cd8a0ac1a5a18d0debc655754265521",
         intel: "2ff65fe0dd405d204c29e5094308f0af0f8e8e996ab70b54f7b695b143ade2b6"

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
