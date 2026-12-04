cask "remynd" do
  version "1.2.10130"
  sha256 "52f7ab819be0f37a650c89dcd7566c7f409c7ad7944185d5586e6e953c6dd1b8"

  url "https://artifacts-release.remyndai.com/getReleaseFile?buildNumber=#{version.patch}&filename=ReMynd.dmg"
  name "ReMynd"
  desc "Screen and call recorder with search and AI questions"
  homepage "https://remyndai.com/"

  livecheck do
    url "https://artifacts-release.remyndai.com/getReleaseFile?branch=release&filename=feed.xml"
    strategy :sparkle do |item|
      item.short_version[/^\d+(?:\.\d+)+/]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "ReMynd.app"

  zap trash: [
    "~/Library/Application Support/ai.m37.screenomex",
    "~/Library/Caches/ai.m37.screenomex",
    "~/Library/Caches/ai.m37.screenomex.FrameCache",
    "~/Library/HTTPStorages/ai.m37.screenomex",
    "~/Library/Preferences/ai.m37.screenomex.plist",
  ]
end
