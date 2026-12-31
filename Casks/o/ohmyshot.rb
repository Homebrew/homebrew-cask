cask "ohmyshot" do
  version "0.15.1"
  sha256 "9aa382b8f2bb2908998a7569dba4440e8ec530fc7b1e57a04532d1a353881f3c"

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
