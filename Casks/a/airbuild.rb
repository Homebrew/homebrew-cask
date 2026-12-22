cask "airbuild" do
  version "1.8.7.12"
  sha256 "6e0a355ab7196ba6079e7dd57a988fee6fdfd9f6e3736aa557a02a7b4b47f7b1"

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
