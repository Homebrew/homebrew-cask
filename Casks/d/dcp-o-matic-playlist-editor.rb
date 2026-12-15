cask "dcp-o-matic-playlist-editor" do
  version "2.19.3"
  sha256 "bfe9c6a096f93678de70ba2dd97c5c7be995f29b6ac780099435aabeaadff60b"

  url "https://download.dcpomatic.com/dl.php?id=osx-10.10-playlist&version=#{version}"
  name "DCP-o-matic Playlist Editor"
  desc "Convert video, audio and subtitles into DCP (Digital Cinema Package)"
  homepage "https://dcpomatic.com/"

  livecheck do
    cask "dcp-o-matic"
  end

  depends_on :macos

  app "DCP-o-matic #{version.major} Playlist Editor.app"

  zap trash: "~/Library/Preferences/com.dcpomatic.playlist.plist"
end
