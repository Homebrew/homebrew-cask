cask "cemu" do
  arch arm: "arm", intel: "intel"

  version "3.0.2"
  sha256 arm:   "442b97e3a96f8a0096bac136a630cae4c54ea793d8e87a039c498d5abfe4783b",
         intel: "53c4663a199e385476541d070893a3170890fe19eec0388c46b72a40d3514013"

  url "https://github.com/CE-Programming/CEmu/releases/download/v#{version}/CEmu-v#{version}_mac_#{arch}.dmg"
  name "CEmu"
  desc "TI-84 Plus CE and TI-83 Premium CE calculator emulator"
  homepage "https://ce-programming.github.io/CEmu/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "CEmu.app"

  uninstall quit: "com.yourcompany.CEmu"

  zap trash: [
    "~/Library/Preferences/cemu-dev",
    "~/Library/Preferences/com.yourcompany.CEmu.plist",
  ]
end
