cask "programmabletooltip" do
  arch arm: "arm64", intel: "x64"

  version "5.0.0"
  sha256 arm:   "42b0098816c12b431c0c0b1e28ff371be0b8e1c9ce92fb0227078acd2c462502",
         intel: "6f34a68ebe161afad8b01cd64681f1da1f4dccd31ad1784cd302e28fca79dc31"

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
