cask "wheelwizard" do
  arch arm: "arm64", intel: "intel"

  version "2.6.7"
  sha256 arm:   "96f689e2c215b66e848ae91d590c4bfdf501ae31f7b667b0e6f52d06dab760ea",
         intel: "cb97e83e3767e360dd49b2ac194ff69efc950f71ca5d92b341ca878aba058ed9"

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
