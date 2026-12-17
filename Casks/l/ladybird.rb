cask "ladybird" do
  version "2026.51.1"
  sha256 "7a7834b15ea0b2f65c9be26799f580efdae5d62b362d45bcf95695a949612b09"

  url "https://download.ladybird.org/macos/#{version}/ladybird-#{version}-macOS-arm64.dmg"
  name "Ladybird"
  desc "Web browser"
  homepage "https://ladybird.org/"

  livecheck do
    url "https://download.ladybird.org/macos/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Ladybird.app"

  uninstall quit: "org.ladybird.Ladybird"

  zap trash: [
    "~/Library/Application Support/Ladybird",
    "~/Library/Caches/Ladybird",
    "~/Library/Preferences/Ladybird",
    "~/Library/Preferences/org.ladybird.Ladybird.plist",
  ]
end
