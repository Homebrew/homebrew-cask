cask "cemu" do
  arch arm: "arm", intel: "intel"

  version "3.1"
  sha256 arm:   "19fbb7b7b62e272d2f5c2a5e0e83d8a213ae79f62dd5ac5665e7a7b505db2906",
         intel: "08b258cf1ad7d9f9a6a454a76fdf397116dfc812ebf2020aae6951764b02b49e"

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
