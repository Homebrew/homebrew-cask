cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.9.10"
  sha256 arm:   "5778e9ac0ea612ce7655c82c616be01fddd11672a87633c4cebebca2b6d897e1",
         intel: "c1fa76a1d572501fe105bbd75abccd9c913a9cd1f095287da796c0fdc3614456"

  url "https://github.com/mjyoke1111/EasyPlay/releases/download/v#{version}/easyPLAY-#{version}-mac-#{arch}.dmg"
  name "easyPLAY"
  desc "Multi-platform open-source cinema media player, Stremio/Nuvio addon engine and IPTV"
  homepage "https://github.com/mjyoke1111/EasyPlay"

  app "easyPLAY.app"
end
