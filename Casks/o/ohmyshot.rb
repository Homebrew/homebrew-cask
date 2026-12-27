cask "ohmyshot" do
  version "0.12.2"
  sha256 "549923675bb029dd92852477fb78046074b776f9719cf8b27005f74317b8d1a5"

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
