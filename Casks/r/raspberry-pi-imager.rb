cask "raspberry-pi-imager" do
  version "2.1.0"
  sha256 "3632c03a55bf31a3d061ce344a70f4bdd5a86104e01605fae4ec2e6a8001a8b8"

  url "https://github.com/raspberrypi/rpi-imager/releases/download/v#{version}/imager_#{version}.dmg"
  name "Raspberry Pi Imager"
  desc "Imaging utility to install operating systems to a microSD card"
  homepage "https://www.raspberrypi.com/software/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Raspberry Pi Imager.app"

  zap trash: [
    "~/Library/Caches/Raspberry Pi",
    "~/Library/Preferences/com.raspberrypi.Raspberry Pi Imager.plist",
    "~/Library/Saved Application State/com.raspberrypi.imagingutility.savedState",
  ]
end
