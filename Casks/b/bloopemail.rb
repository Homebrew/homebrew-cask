cask "bloopemail" do
  version "1.8.32"
  sha256 "85b82f8503790ce432f0d7802978958ea91eea77f71315126845b823ff93478e"

  url "https://github.com/bloop-email/releases/releases/download/mac-v#{version}/Bloop.email-#{version}.zip"
  name "Bloop.email"
  desc "Email client"
  homepage "https://bloop.email/"

  livecheck do
    url "https://bloop.email/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Bloop.email.app"
  binary "#{appdir}/Bloop.email.app/Contents/Helpers/bloop"

  zap trash: [
    "~/.config/bloop",
    "~/Library/Application Scripts/email.bloop.app",
    "~/Library/Application Scripts/email.bloop.app.widget",
    "~/Library/Application Scripts/RC74LQ8PFR.email.bloop.app",
    "~/Library/Caches/email.bloop.app.sparkle",
    "~/Library/Containers/email.bloop.app",
    "~/Library/Containers/email.bloop.app.widget",
    "~/Library/Group Containers/RC74LQ8PFR.email.bloop.app",
    "~/Library/Preferences/email.bloop.app.plist",
  ]
end
