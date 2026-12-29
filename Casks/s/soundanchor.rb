cask "soundanchor" do
  version "1.9.7"
  sha256 "492823762c14fba21d34bbd6e0b00cc89c491d86f196700c3872187e37f3350b"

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
