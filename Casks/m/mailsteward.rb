cask "mailsteward" do
  version "18.2.3"
  sha256 "3596dac0360ffd7d58f79928bb88a0d029bc7fac3feee479f3d1c1015b022a74"

  url "https://s3.amazonaws.com/mailsteward/images/MailSteward_#{version}.zip"
  name "MailSteward"
  desc "Email management tool for Apple Mail and Postbox"
  homepage "https://mailsteward.com/"

  livecheck do
    url "https://mailsteward.com/upgrade.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "MailSteward.app"

  uninstall quit: "com.pubblog.MailSteward"

  zap trash: [
    "~/Library/Caches/com.apple.helpd/Generated/MailSteward Help*",
    "~/Library/Preferences/com.pubblog.MailSteward.plist",
    "~/Library/Saved Application State/com.pubblog.MailSteward.savedState",
  ]
end
