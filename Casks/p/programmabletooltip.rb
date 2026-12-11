cask "programmabletooltip" do
  arch arm: "arm64", intel: "x64"

  version "5.0.1"
  sha256 arm:   "0afc4e75bd9928d147c183d325903d517aa813839f4caf41a183e7220122cd29",
         intel: "8105072cecb53546ca07d4a071daa698211a0a3becd5b7c21fc18c2155c2fdda"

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
