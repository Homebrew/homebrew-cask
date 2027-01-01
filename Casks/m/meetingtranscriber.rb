cask "meetingtranscriber" do
  version "0.12.0"
  sha256 "1d35123d63bfc3a0c4b8deb6117a959f90491f7ed9aebf876a53d22df158f6d7"

  url "https://github.com/pasrom/meeting-transcriber/releases/download/v#{version}/MeetingTranscriber-#{version}.dmg"
  name "Meeting Transcriber"
  desc "On-device meeting recorder and transcriber"
  homepage "https://meetingtranscriber.app/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MeetingTranscriber.app"

  uninstall login_item: "MeetingTranscriber"

  zap quit:  "app.meetingtranscriber",
      trash: [
        "~/.meeting-transcriber",
        "~/Library/Application Support/MeetingTranscriber",
        "~/Library/Caches/app.meetingtranscriber",
        "~/Library/Caches/com.meetingtranscriber.app",
        "~/Library/HTTPStorages/app.meetingtranscriber",
        "~/Library/HTTPStorages/com.meetingtranscriber.app",
        "~/Library/Logs/MeetingTranscriber",
        "~/Library/Preferences/app.meetingtranscriber.plist",
        "~/Library/Preferences/com.meetingtranscriber.app.plist",
      ]
end
