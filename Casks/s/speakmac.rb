cask "speakmac" do
  version "5.12.0,92"
  sha256 "a2edda30640ff0a8a51942e5dde148da194833fee96e091ba54750eec2586dd5"

  url "https://www.speakmac.app/api/updates/download/Speakmac-#{version.csv.first}-#{version.csv.second}-staging.zip"
  name "Speakmac"
  desc "On-device voice dictation and bot-free local meeting transcription"
  homepage "https://www.speakmac.app/"

  livecheck do
    url "https://www.speakmac.app/api/updates/appcast/production"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Speakmac.app"

  uninstall quit: "com.kiran.speakmac"

  zap trash: [
    "~/Library/Application Support/com.kiran.speakmac",
    "~/Library/Application Support/Speakmac",
    "~/Library/Caches/com.crashlytics.data/com.kiran.speakmac",
    "~/Library/Caches/com.kiran.speakmac",
    "~/Library/HTTPStorages/com.kiran.speakmac",
    "~/Library/HTTPStorages/com.kiran.speakmac.binarycookies",
    "~/Library/Preferences/com.kiran.speakmac.plist",
  ]
end
