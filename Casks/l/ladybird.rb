cask "ladybird" do
  version "2026.49.2"
  sha256 "fc7b749402371462d91501ba3e9d76adee6798879407b0d2b3081a909ce58f93"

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
