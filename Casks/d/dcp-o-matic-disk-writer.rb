cask "dcp-o-matic-disk-writer" do
  version "2.19.4"
  sha256 "6386b422469ed0f13d1bd67fdb5549b6c61d74860273a77bc804010a84bacb7d"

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
