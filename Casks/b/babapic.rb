cask "babapic" do
  version "1.1.3,24"
  sha256 "95e599fd5d7d95e0fa6b13b0386a4c7e7d9ea517ebf1c44aad5dd3021823a4bc"

  url "https://www.babapic.cc/downloads/BabaPic-#{version.csv.first}-#{version.csv.second}.dmg"
  name "BabaPic"
  desc "Batch image compressor and converter"
  homepage "https://www.babapic.cc/"

  livecheck do
    url "https://www.babapic.cc/updates/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :ventura

  app "BabaPic.app"
end
