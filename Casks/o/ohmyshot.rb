cask "ohmyshot" do
  version "0.10.1"
  sha256 "6fad51c85be41dcb9f1b9f936068b5fa44d3003638b0e8d3fa12a3240c19b283"

  url "https://github.com/MMFoundation/OhMyShot/releases/download/v#{version}/OhMyShot-#{version}.dmg"
  name "OhMyShot"
  desc "Screen capture and recording tool"
  homepage "https://www.ohmyshot.org/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "OhMyShot.app"

  zap trash: [
    "~/Library/Application Scripts/io.github.fzlzjerry.ohmyshot.share",
    "~/Library/Application Support/io.github.fzlzjerry.ohmyshot",
    "~/Library/Caches/io.github.fzlzjerry.ohmyshot*",
    "~/Library/Containers/io.github.fzlzjerry.ohmyshot.share",
    "~/Library/HTTPStorages/io.github.fzlzjerry.ohmyshot",
    "~/Library/Preferences/io.github.fzlzjerry.ohmyshot.plist",
  ]
end
