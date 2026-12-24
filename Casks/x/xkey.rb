cask "xkey" do
  version "1.2.33,20261225"
  sha256 "0d7c193d7a9f77789489392ddc09ea15b9d56a3b5e616e5c930bc8ad0c9c45e4"

  url "https://github.com/xmannv/xkey/releases/download/v#{version.csv.first}-#{version.csv.second}/XKey.dmg"
  name "XKey"
  desc "Vietnamese input method engine"
  homepage "https://github.com/xmannv/xkey/"

  livecheck do
    url "https://xmannv.github.io/xkey/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :monterey

  app "XKey.app"

  uninstall quit: "com.codetay.XKey"

  zap trash: [
    "~/Library/Application Scripts/7E6Z9B4F2H.com.codetay.inputmethod.XKey",
    "~/Library/Application Support/XKey",
    "~/Library/Group Containers/7E6Z9B4F2H.com.codetay.inputmethod.XKey",
    "~/Library/Preferences/com.codetay.XKey.plist",
  ]
end
