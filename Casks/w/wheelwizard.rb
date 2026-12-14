cask "wheelwizard" do
  arch arm: "arm64", intel: "intel"

  version "2.6.10"
  sha256 arm:   "ea1de9cd4f2779411bed509cd86d0e28b68cfff346e984a52c24bc663059e3fb",
         intel: "0a8ed87fbcd6127acee73d9690de1a958efa32690f5aacb8082329f9ea3c24f4"

  url "https://github.com/TeamWheelWizard/WheelWizard/releases/download/v#{version}/WheelWizard-macOS#{arch}.dmg"
  name "Wheel Wizard"
  desc "Mod manager for Mario Kart Wii and Retro Rewind"
  homepage "https://github.com/TeamWheelWizard/WheelWizard"

  depends_on macos: :monterey

  app "WheelWizard.app"

  zap trash: [
    "~/.net/WheelWizard",
    "~/Library/Preferences/ga.gabema.WheelWizard.plist",
  ]
end
