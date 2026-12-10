cask "sonic-lineup" do
  version "1.1"
  sha256 "ebf5e90dbfd6cc5c3fcdd0004830d5cb7ff8b6f05ad9c7c4cac810d7a7b48c4c"

  url "https://github.com/sonic-visualiser/sonic-lineup/releases/download/v#{version}/Sonic.Lineup-#{version}.dmg"
  name "Sonic Lineup"
  desc "Rapid visualisation of multiple audio files for comparison"
  homepage "https://sonicvisualiser.org/sonic-lineup/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Sonic Lineup.app"

  uninstall quit: "org.sonicvisualiser.SonicLineup"

  zap trash: [
    "~/Library/Application Support/sonic-visualiser/Sonic Lineup",
    "~/Library/Preferences/org.sonicvisualiser.Sonic Lineup.plist",
    "~/Library/Preferences/org.sonicvisualiser.SonicLineup.plist",
    "~/Library/Saved Application State/org.sonicvisualiser.SonicLineup.savedState",
  ]

  caveats do
    requires_rosetta
  end
end
