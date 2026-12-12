cask "jitsi-meet" do
  version "2026.12.0"
  sha256 "e60b2a0af35f6e41868ea5d6b84fbc85de6739f894c4d901f71a33a9bd244a25"

  url "https://github.com/jitsi/jitsi-meet-electron/releases/download/v#{version}/jitsi-meet.dmg"
  name "Jitsi Meet"
  desc "Secure video conferencing app"
  homepage "https://github.com/jitsi/jitsi-meet-electron/"

  auto_updates true
  depends_on macos: :ventura

  app "Jitsi Meet.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.jitsi.jitsi-meet.sfl*",
    "~/Library/Application Support/Jitsi Meet",
    "~/Library/Logs/Jitsi Meet",
    "~/Library/Preferences/org.jitsi.jitsi-meet.plist",
  ]
end
