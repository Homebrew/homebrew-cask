cask "bloopemail" do
  version "1.7.99"
  sha256 "224eb5446eb7b5851d43e4af48f3ae35be16ca0137ee1da6ada09d45c5a4e3ec"

  url "https://25aickwyk13jptn2.public.blob.vercel-storage.com/releases/Bloop.email-#{version}.zip"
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
