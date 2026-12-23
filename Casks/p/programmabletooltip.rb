cask "programmabletooltip" do
  arch arm: "arm64", intel: "x64"

  version "5.2.3"
  sha256 arm:   "a5c46a7cd3b2af12280e3c3796f7b467b290ebbc5e1933a54e67ed90a09a946d",
         intel: "d35b9694da6b957b3ac0f392b70e1e93576ee40e892feaddd71e450888813a06"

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
