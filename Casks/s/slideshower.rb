cask "slideshower" do
  version "4.19"
  sha256 "6fd76278b5e99a538ca6daf809c2581ef7262d5192d55109361b85bebc639f01"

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
