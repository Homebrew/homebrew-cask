cask "dcp-o-matic" do
  version "2.19.3"
  sha256 "06a5b559da69ecceffacfa67cff5491532d37395c683a148926a9233f8c09e0f"

  url "https://download.dcpomatic.com/dl.php?id=osx-10.10-main&version=#{version}"
  name "DCP-o-matic"
  desc "Convert video, audio and subtitles into DCP (Digital Cinema Package)"
  homepage "https://dcpomatic.com/"

  livecheck do
    url "https://git.carlh.net/git/dcpomatic.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :macos

  app "DCP-o-matic #{version.major}.app"

  uninstall quit: "com.dcpomatic"

  zap trash: "~/Library/Preferences/com.dcpomatic"
end
