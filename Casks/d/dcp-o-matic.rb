cask "dcp-o-matic" do
  version "2.18.53"
  sha256 "4b767e663543925f796782dd7b58e779094782ec0c8ad6a183cb8ee3597d0a85"

  url "https://download.dcpomatic.com/dl.php?id=osx-10.10-main&version=#{version}"
  name "DCP-o-matic"
  desc "Convert video, audio and subtitles into DCP (Digital Cinema Package)"
  homepage "https://dcpomatic.com/"

  livecheck do
    url "https://git.carlh.net/git/dcpomatic.git"
    regex(/^v?(\d+\.\d*[02468](?:\.\d+)+)$/i)
  end

  depends_on :macos

  app "DCP-o-matic #{version.major}.app"

  uninstall quit: "com.dcpomatic"

  zap trash: "~/Library/Preferences/com.dcpomatic"
end
