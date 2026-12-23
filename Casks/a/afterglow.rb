cask "afterglow" do
  version "1.2"
  sha256 "5a578ff4b1a5bd279c08654f6c667af2275ad4ecf3b27b8ce2af9f6ce79ec035"

  url "https://morphing.cloud/afterglow/Afterglow-v#{version}.dmg"
  name "Afterglow"
  desc "Classic After Dark screen savers emulator"
  homepage "https://morphing.cloud/afterglow/"

  livecheck do
    url "https://morphing.cloud/afterglow/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Afterglow.app"

  zap trash: [
    "~/Library/Application Support/Afterglow",
    "~/Library/Caches/cloud.morphing.afterglow",
    "~/Library/HTTPStorages/cloud.morphing.afterglow",
    "~/Library/Preferences/cloud.morphing.afterglow.plist",
  ]
end
