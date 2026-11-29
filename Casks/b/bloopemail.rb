cask "bloopemail" do
  version "1.7.61"
  sha256 "a75f7f6250c698c10faa91b91b8ec0c52d5a78e4c53c6fb95152ca1349425bf6"

  url "https://25aickwyk13jptn2.public.blob.vercel-storage.com/releases/Bloop.email-#{version}.zip",
      verified: "25aickwyk13jptn2.public.blob.vercel-storage.com/releases/"
  name "Bloop.email"
  desc "Email client with calendar, contacts and command-line tool"
  homepage "https://bloop.email/"

  livecheck do
    url "https://bloop.email/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Bloop.email.app"
  binary "#{appdir}/Bloop.email.app/Contents/Helpers/bloop"
  manpage "#{appdir}/Bloop.email.app/Contents/Resources/bloop.1"
  bash_completion "#{appdir}/Bloop.email.app/Contents/Resources/bloop.bash"
  zsh_completion "#{appdir}/Bloop.email.app/Contents/Resources/_bloop"
  fish_completion "#{appdir}/Bloop.email.app/Contents/Resources/bloop.fish"

  uninstall quit: "email.bloop.app"

  zap trash: [
    "~/.config/bloop",
    "~/.local/bin/bloop",
    "~/Library/Application Scripts/email.bloop.app",
    "~/Library/Application Scripts/email.bloop.app.widget",
    "~/Library/Application Scripts/RC74LQ8PFR.email.bloop.app",
    "~/Library/Caches/CloudKit/email.bloop.app",
    "~/Library/Caches/email.bloop.app.sparkle",
    "~/Library/Containers/email.bloop.app",
    "~/Library/Containers/email.bloop.app.widget",
    "~/Library/Group Containers/RC74LQ8PFR.email.bloop.app",
    "~/Library/Preferences/email.bloop.app.plist",
  ]
end
