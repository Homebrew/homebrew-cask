cask "mcreator" do
  arch arm: "aarch64", intel: "64bit"

  version "2026.3.51715"
  sha256 arm:   "183629e06cca499f775f0bc35ecf994dffde2f2627f396e62679660c472a85ca",
         intel: "1beb190a8b800d85b724511226e1b6d0f4904540612a9f228a5f0c1459d6af7b"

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
