cask "mailbird" do
  version "4.39.0"
  sha256 "b5bbf8c4a506b18db5e248277a0dfe4701160d685748c095f97bccb6da5e45dd"

  url "https://download.getmailbird.com/installers/mailbird_next/macos/Mailbird-for-Mac-#{version}.dmg"
  name "Mailbird"
  desc "Email client"
  homepage "https://www.getmailbird.com/"

  livecheck do
    url "https://links.getmailbird.com/mailbird_mac_universal_installer"
    strategy :header_match
  end

  depends_on macos: :ventura

  app "Mailbird.app"

  zap trash: [
    "~/Library/Preferences/com.getmailbird.Mailbird Helper (Renderer).plist",
    "~/Library/Preferences/com.getmailbird.Mailbird.plist",
    "~/Library/Saved Application State/com.getmailbird.Mailbird.savedState",
  ]
end
