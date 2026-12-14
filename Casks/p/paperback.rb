cask "paperback" do
  version "1.2.0"
  sha256 "15e9938a20c36bcc0dbb811b3f3b4298b5c7c717576652fb892201870b792d33"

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
