cask "slideshower" do
  version "4.18"
  sha256 "849adbeefdbb62286a90ad598d6d8384d0ef420005474e3ad36ad959c350ba7a"

  url "https://slideshower.com/slideshower_#{version.dots_to_underscores}.dmg"
  name "Slideshower for macOS"
  desc "Slideshow application"
  homepage "https://slideshower.com/"

  livecheck do
    url "https://slideshower.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :monterey

  app "Slideshower for macOS.app"

  zap trash: [
    "~/Library/Application Scripts/trybulski.slideshower",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/trybulski.slideshower.sfl*",
    "~/Library/Containers/trybulski.slideshower",
  ]
end
