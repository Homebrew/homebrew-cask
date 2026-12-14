cask "programmabletooltip" do
  arch arm: "arm64", intel: "x64"

  version "5.1.3"
  sha256 arm:   "dc6b948f6a0e15b6e23892de72a53d9e16fd9f912e70c5e49009f3be18538619",
         intel: "7915702d2903384f1bf61578456ec2fb5936d784d684ffa8a89a138b304f2154"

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
