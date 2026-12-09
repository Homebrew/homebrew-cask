cask "caffeine" do
  version "1.6.4"
  sha256 "792cf299c193b6e82d12877129844b05df8f21d4165655d4567e60291c6bd5e7"

  url "https://github.com/domzilla/Caffeine/releases/download/v#{version}/Caffeine_#{version}.zip"
  name "Caffeine"
  desc "Utility that prevents the system from going to sleep"
  homepage "https://github.com/domzilla/Caffeine"

  depends_on macos: :sonoma

  app "Caffeine.app"

  uninstall quit: [
    "com.intelliscapesolutions.caffeine",
    "net.domzilla.caffeine",
  ]

  zap trash: [
    "~/Library/Application Scripts/net.domzilla.caffeine",
    "~/Library/Application Support/com.intelliscapesolutions.caffeine",
    "~/Library/Caches/com.intelliscapesolutions.caffeine",
    "~/Library/Containers/net.domzilla.caffeine",
    "~/Library/HTTPStorages/com.intelliscapesolutions.caffeine.binarycookies",
    "~/Library/Preferences/com.intelliscapesolutions.caffeine.plist",
    "~/Library/WebKit/com.intelliscapesolutions.caffeine",
  ]
end
