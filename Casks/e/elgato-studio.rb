cask "elgato-studio" do
  version "2.1.0.2482"
  sha256 "e787dfa8b75afb43e024c466c5087ba8058a2af560951c22723e86f2ab8d4574"

  url "https://edge.elgato.com/egc/macos/estm/release/ElgatoStudio-#{version}.dmg"
  name "Elgato Studio"
  desc "Capture and manage Elgato devices for content creation"
  homepage "https://www.elgato.com/ww/en/s/downloads"

  livecheck do
    url "https://gc-updates.elgato.com/mac/estm-update/final/feed-manual.xml"
    regex(/ElgatoStudio[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Elgato Studio.app"

  zap trash: [
    "~/Library/Application Scripts/com.elgato.studio",
    "~/Library/Application Support/com.elgato.studio",
    "~/Library/Caches/com.elgato.studio",
    "~/Library/Containers/com.elgato.studio",
    "~/Library/Preferences/com.elgato.studio.plist",
    "~/Library/Saved Application State/com.elgato.studio.savedState",
  ]
end
