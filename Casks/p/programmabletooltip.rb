cask "programmabletooltip" do
  arch arm: "arm64", intel: "x64"

  version "5.2.2"
  sha256 arm:   "4263c89689156f01d34d5ff6c673d4f3bcca05a857405b06ba19384754dfeb38",
         intel: "5f8823737fcdde116429dbfd219905066b6a8964633e8683a700bde41d9dc2f4"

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
