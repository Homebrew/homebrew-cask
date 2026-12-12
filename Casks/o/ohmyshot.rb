cask "ohmyshot" do
  version "0.11.0"
  sha256 "0c181bb2c0fcfd3c158ac4061a85b489b866cd1ac9f4dc918a7d27fc21186fe9"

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
