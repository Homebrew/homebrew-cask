cask "paperback" do
  version "1.1.0"
  sha256 "912bd0966b23325762171a6092b15cfb7708d9dccd0a2e3f261e0e2ea794c8b8"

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
