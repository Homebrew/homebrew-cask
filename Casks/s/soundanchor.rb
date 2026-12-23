cask "soundanchor" do
  version "1.9.4"
  sha256 "17d414afc35385bc319bb1cb99afe6d494de20acd3f7a4866e662205ecbad37c"

  url "https://cdn.kopiro.me/soundanchor/soundanchor-#{version}.dmg"
  name "SoundAnchor"
  desc "Audio device utility"
  homepage "https://apps.kopiro.me/soundanchor/"

  livecheck do
    url "https://cdn.kopiro.me/soundanchor/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "soundanchor.app", target: "SoundAnchor.app"

  uninstall quit: "me.kopiro.soundanchor"

  zap trash: [
    "~/Library/Application Scripts/me.kopiro.soundanchor",
    "~/Library/Containers/me.kopiro.soundanchor",
  ]
end
