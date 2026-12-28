cask "pibar" do
  version "1.2.3"
  sha256 "1a07f43fa9409c47dd252563c70d4e810e4332ca1981d5b6172cdfa14759047c"

  url "https://amiantos.s3.amazonaws.com/PiBar-#{version}.zip"
  name "PiBar"
  desc "Pi-hole(s) management in the menu bar"
  homepage "https://github.com/amiantos/pibar"

  # The GitHub release descriptions contain a link to the AWS zip file, so we
  # check releases instead of Git tags.
  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "PiBar.app"

  zap trash: [
    "~/Library/Application Scripts/net.amiantos.PiBar",
    "~/Library/Containers/net.amiantos.PiBar",
  ]
end
