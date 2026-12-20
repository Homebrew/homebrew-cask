cask "programmabletooltip" do
  arch arm: "arm64", intel: "x64"

  version "5.2.1"
  sha256 arm:   "523f7d39839b715259e8ca22e1d41fbb45576d967946e73ad73a8a5d2f0e8dc0",
         intel: "2fa3012aec7fdfd14b86049fa2e877d94249525e7aa9912dbf74b2bbacb99de7"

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
