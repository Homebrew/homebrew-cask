cask "mcreator" do
  arch arm: "aarch64", intel: "64bit"

  version "2026.3.48716"
  sha256 arm:   "fb3aded2537384d033708d09675d0a0c349c5dccfb002ba20ffac94799243c9d",
         intel: "fdc84b626b088372439ff4c7eb95e72050b2202f1b6bbf4a44c4cfbdd8e1d39e"

  url "https://github.com/MCreator/MCreator/releases/download/#{version}/MCreator.#{version.major_minor}.Mac.#{arch}.dmg"
  name "MCreator"
  desc "Software used to make Minecraft Java Edition mods"
  homepage "https://mcreator.net/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "MCreator.app"

  uninstall quit: "net.mcreator"

  zap trash: "~/.mcreator"
end
