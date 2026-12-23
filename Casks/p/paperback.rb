cask "paperback" do
  version "1.3.0"
  sha256 "3903d868feb2b227d2c130768954c591bc4c9fc5f04d53cd4210a09065a77fdd"

  url "https://github.com/trypsynth/paperback/releases/download/#{version}/paperback.dmg"
  name "Paperback"
  desc "Accessible ebook and document reader"
  homepage "https://paperback.dev/"

  auto_updates true
  depends_on macos: :sequoia

  app "Paperback.app"
  binary "#{appdir}/Paperback.app/Contents/MacOS/pb"

  zap trash: [
    "~/Library/Application Support/Paperback",
    "~/Library/Caches/com.trypsynth.paperback",
    "~/Library/Caches/paperback",
    "~/Library/Preferences/com.trypsynth.paperback.plist",
    "~/Library/Preferences/paperback.plist",
    "~/Library/WebKit/com.trypsynth.paperback",
  ]
end
