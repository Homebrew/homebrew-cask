cask "dcp-o-matic" do
  version "2.19.4"
  sha256 "07f10dd60e3c80cf6de602b8d8c1026175f98998a15ce63369251df9e2c520ce"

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
