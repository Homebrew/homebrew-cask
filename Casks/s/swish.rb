cask "swish" do
  version "1.13.4"
  sha256 "2534982bec5be88ff4cae10d56cb97b5d4be73e401de0afc9ac7b660e1b67440"

  url "https://github.com/chrenn/swish-dl/releases/download/#{version}/Swish.dmg"
  name "Swish"
  desc "Control windows and applications right from your trackpad"
  homepage "https://highlyopinionated.co/swish/"

  livecheck do
    url "https://highlyopinionated.co/swish/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "Swish.app"

  uninstall quit: "co.highlyopinionated.swish"

  zap trash: [
    "~/Library/Application Support/Swish",
    "~/Library/Caches/co.highlyopinionated.swish",
    "~/Library/Cookies/co.highlyopinionated.swish.binarycookies",
    "~/Library/HTTPStorages/co.highlyopinionated.swish",
    "~/Library/HTTPStorages/co.highlyopinionated.swish.binarycookies",
    "~/Library/Preferences/co.highlyopinionated.swish.plist",
  ]
end
