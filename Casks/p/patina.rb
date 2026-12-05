cask "patina" do
  version "0.2.0"
  sha256 "8e5f2896fd5210874b1cc53d226b49292b7a84a1df14cb0e361cadfb145c5a1b"

  url "https://github.com/jzbz/patina/releases/download/v#{version}/patina-v#{version}-macos-universal.zip"
  name "Patina"
  desc "Media player powered by mpv, with Jellyfin and YouTube clients"
  homepage "https://patina.video/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Patina.app"
  binary "#{appdir}/Patina.app/Contents/MacOS/patina"

  zap trash: [
    "~/Library/Application Support/video.patina.Patina",
    "~/Library/Preferences/video.patina.Patina.plist",
    "~/Library/Saved Application State/video.patina.Patina.savedState",
  ]
end
