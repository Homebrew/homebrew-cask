cask "jitsi-meet" do
  version "2026.12.1"
  sha256 "d1d7de98e804d19e544b8ed895045f85bddabca3e6e3fc9fc242f64d701ab63a"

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
