cask "meetily" do
  version "0.5.1"
  sha256 "d5eb43969012cc8020f8b4850ddda80685b263ddbec90db9d73be4333d75b6e9"

  url "https://github.com/Zackriya-Solutions/meetily/releases/download/v#{version}/meetily_#{version}_aarch64.dmg"
  name "Meetily"
  desc "Meeting transcription and analysis application"
  homepage "https://meetily.ai/"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "meetily.app"

  zap trash: [
    "~/Library/Application Support/com.meetily.ai",
    "~/Library/Application Support/meetily",
    "~/Library/Caches/com.meetily.ai",
    "~/Library/Logs/meetily",
    "~/Library/Preferences/com.meetily.ai.plist",
    "~/Library/Saved Application State/com.meetily.ai.savedState",
    "~/Library/WebKit/com.meetily.ai",
  ]
end
