cask "ssh-config-editor" do
  version "2.6.13,114"
  sha256 "f5a6f2b96570842029ace90fd7c1171a7167f9cac4021ce666a71b1c98f0aec8"

  url "https://hejki.org/download/ssheditor/SSHConfigEditor-#{version.csv.second}.dmg"
  name "SSH Config Editor"
  desc "Tool for managing the OpenSSH ssh client configuration file"
  homepage "https://www.hejki.org/ssheditor/"

  livecheck do
    url "https://hejki.org/download/ssheditor/appcast#{version.major}.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.nice_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SSH Config Editor.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.hejki.osx.sshce.sfl*",
    "~/Library/Application Support/SSH Config Editor",
    "~/Library/Caches/org.hejki.osx.sshce",
    "~/Library/HTTPStorages/org.hejki.osx.sshce*",
    "~/Library/Preferences/org.hejki.osx.sshce.plist",
    "~/Library/Saved Application State/org.hejki.osx.sshce.savedState",
    "~/Library/WebKit/org.hejki.osx.sshce",
  ]
end
