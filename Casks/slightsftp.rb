cask "slightsftp" do
  version "1.11.0"

  on_intel do
    sha256 "4245ba0230b78e2cde54155545d065b92c3562ba1d7328220b9422ea41f580cf"

    url "https://github.com/slightlabs/slightsftp/releases/download/v#{version}/SLightSFTP-#{version}-x64.dmg"
  end
  on_arm do
    sha256 "af179ccc06435c4b76f0a0b7e756916ab4d92700e8611005b39f6286e4fc3adb"

    url "https://github.com/slightlabs/slightsftp/releases/download/v#{version}/SLightSFTP-#{version}-arm64.dmg"
  end

  name "SLightSFTP"
  desc "Multi-user FTP/SFTP server with GUI management"
  homepage "https://github.com/slightlabs/slightsftp"

  app "SLightSFTP.app"

  zap trash: [
    "~/Library/Application Support/SLightSFTP",
    "~/Library/Preferences/com.slightsftp.app.plist",
    "~/Library/Saved Application State/com.slightsftp.app.savedState",
  ]
end
