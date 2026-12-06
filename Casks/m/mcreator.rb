cask "mcreator" do
  arch arm: "aarch64", intel: "64bit"

  version "2026.3.49611"
  sha256 arm:   "3f8e915eb7d5e1a138e0841358fedba8078193d67b8f17164a7d2da52cbaef1f",
         intel: "2bcf3039af21356d818ddf699f932577e6a9764e82da0f233c0f7ed9c86763ac"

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
