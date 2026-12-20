cask "airdash" do
  version "3.0.0"
  sha256 "fc61fb6db9c4d648411935130a871e85f60ef243e3cb42b880e774e2f8845cba"

  url "https://github.com/simonbengtsson/airdash/releases/download/v#{version}/airdash.dmg"
  name "AirDash"
  desc "Transfer photos and files to any device"
  homepage "https://airdash-project.web.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "AirDash.app"

  zap trash: [
    "~/Library/Application Scripts/io.flown.airdashn",
    "~/Library/Containers/io.flown.airdashn",
  ]
end
