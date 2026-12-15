cask "dcp-o-matic-disk-writer" do
  version "2.19.3"
  sha256 "2ad9eec153520c1753f68bde6339a11cdfef2adb4fc5e52246815d51da2df2a2"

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
