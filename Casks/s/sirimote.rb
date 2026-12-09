cask "sirimote" do
  version "1.4.7"
  sha256 :no_check

  url "https://eternalstorms.at/sirimote/SiriMote.zip"
  name "SiriMote"
  desc "Control your computer with your Apple TV Siri Remote"
  homepage "https://eternalstorms.at/sirimote"

  livecheck do
    url "https://eternalstorms.at/sirimote/updatefeed.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "SiriMote.app"

  zap trash: [
    "~/Library/HTTPStorages/at.EternalStorms.SiriMote-nonappstore",
    "~/Library/Preferences/at.EternalStorms.SiriMote-nonappstore.plist",
  ]
end
