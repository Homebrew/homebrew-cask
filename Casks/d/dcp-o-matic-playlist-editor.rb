cask "dcp-o-matic-playlist-editor" do
  version "2.18.53"
  sha256 "73df2ee76c9c6a470af79d21a376ad1b65d44235857ea7949ad981485bfea616"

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
