cask "interviewman" do
  version "2.7.31"
  sha256 "bde12b8f7ac24601d6e9bddb3489de4d6e55e066dcfbc1ade202fadfb0d1bd85"

  url "https://releases.interviewman.com/macos-stealth/InterviewMan-#{version}.dmg"
  name "InterviewMan"
  desc "AI interview assistant"
  homepage "https://interviewman.com/"

  livecheck do
    url "https://interviewman.com/download"
    regex(/InterviewMan[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :monterey

  app "InterviewMan Launcher.app"

  uninstall quit: "com.interviewman.launcher"

  zap trash: [
    "~/Library/Application Scripts/com.interviewman.*",
    "~/Library/Application Support/com.interviewman.*",
    "~/Library/Application Support/CoreSpeech Helper",
    "~/Library/Caches/com.crashlytics.data/com.interviewman.*",
    "~/Library/Caches/com.interviewman.*",
    "~/Library/Containers/com.interviewman.*",
    "~/Library/Cookies/com.interviewman.*.binarycookies",
    "~/Library/HTTPStorages/com.interviewman.*",
    "~/Library/Preferences/com.interviewman.*.plist",
    "~/Library/Preferences/group.com.interviewman.*.plist",
    "~/Library/Saved Application State/com.interviewman.*.savedState",
    "~/Library/WebKit/com.interviewman.*",
  ]
end
