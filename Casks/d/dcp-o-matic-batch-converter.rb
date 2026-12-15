cask "dcp-o-matic-batch-converter" do
  version "2.19.3"
  sha256 "d4ae4c3e415fdcf4582a16e5c11ae419a25334bd2f3815a05fb54336b2ac5764"

  url "https://download.dcpomatic.com/dl.php?id=osx-10.10-batch&version=#{version}"
  name "DCP-o-matic Batch converter"
  desc "Convert video, audio and subtitles into DCP (Digital Cinema Package)"
  homepage "https://dcpomatic.com/"

  livecheck do
    cask "dcp-o-matic"
  end

  depends_on :macos

  app "DCP-o-matic #{version.major} Batch converter.app"

  zap trash: "~/Library/Preferences/com.dcpomatic.batch.plist"
end
