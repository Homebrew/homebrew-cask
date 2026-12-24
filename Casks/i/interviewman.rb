cask "interviewman" do
  version "2.7.26"
  sha256 "2a786678d7371470bdad0b25bf3e3af7fbfa8d77c1e0936e37dd07af308b04e2"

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
