cask "airbuild" do
  version "1.8.9.22"
  sha256 "4452f78a508dd5180f42b9ea93e8216f69e634b08dc3602b1655ac70f7deba69"

  last_number = version.split(".").last
  url "https://release.air.build/macos/AirBuild-macOS-#{version.major_minor_patch}-#{last_number}.zip"
  name "AirBuild"
  desc "AI agents that build iOS apps and handle App Store review"
  homepage "https://air.build/"

  livecheck do
    url "https://release.air.build/macos/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.nice_version
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "AirBuild.app"

  zap trash: [
    "~/Library/Application Support/plus.yellow.AirBuild",
    "~/Library/Caches/plus.yellow.AirBuild",
    "~/Library/HTTPStorages/plus.yellow.AirBuild",
    "~/Library/Preferences/plus.yellow.AirBuild.plist",
  ]
end
