cask "ohmyshot" do
  version "0.14.1"
  sha256 "831e3a72f1089fa7571af69cc42d45151674c006e5fe5b489db4071ee10496c1"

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
