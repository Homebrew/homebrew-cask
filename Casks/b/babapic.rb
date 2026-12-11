cask "babapic" do
  version "1.1.1"
  sha256 "d5539fdd9ca48fed8c28e3f4099e45c03ee4ba5854b423995a4a163bf01630a2"

  url "https://www.babapic.cc/downloads/BabaPic.dmg"
  name "BabaPic"
  desc "Batch image compressor and converter for Mac"
  homepage "https://www.babapic.cc/"

  livecheck do
    url "https://www.babapic.cc/updates/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: ">= :ventura"

  app "BabaPic.app"
end
