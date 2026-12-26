cask "dcp-o-matic-disk-writer" do
  version "2.18.53"
  sha256 "be00cb72468d5166c1225deda2dfada96104f68bd1d1708e300ca408e8013f35"

  url "https://download.dcpomatic.com/dl.php?id=osx-10.10-disk&version=#{version}"
  name "DCP-o-matic Disk Writer"
  desc "Convert video, audio and subtitles into DCP (Digital Cinema Package)"
  homepage "https://dcpomatic.com/"

  livecheck do
    cask "dcp-o-matic"
  end

  depends_on :macos

  app "DCP-o-matic #{version.major} Disk Writer.app"

  zap trash: "~/Library/Preferences/com.dcpomatic.disk.plist"
end
