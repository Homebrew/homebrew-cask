cask "the-battle-for-wesnoth" do
  version "1.18.8"
  sha256 "aba4db430e18ed9bad7e98e645c620766be0757fbf03eb48d8205eb73471ee15"

  url "https://downloads.sourceforge.net/wesnoth/Wesnoth_#{version}.dmg"
  name "The Battle for Wesnoth"
  desc "Fantasy-themed turn-based strategy game"
  homepage "https://www.wesnoth.org/"

  livecheck do
    url "https://wiki.wesnoth.org/Download"
    regex(/href=.*?Wesnoth[._-]v?(\d+\.\d*[02468](?:\.\d+)*[a-z]?)\.dmg/i)
  end

  depends_on :macos

  app "The Battle for Wesnoth.app"

  zap trash: [
    "~/Library/Application Scripts/org.wesnoth.Wesnoth",
    "~/Library/Containers/org.wesnoth.Wesnoth",
  ]
end
