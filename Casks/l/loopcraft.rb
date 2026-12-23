cask "loopcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1-nightly.20261223.51265782769.1.gbdf456d04c85"
  sha256 arm:   "9e82b8a760a783be259818d34b96617e594a57ae8dbaa7c12477adfece432734",
         intel: "e2e9cf75dfdf56f563114620c13946d913fc5013d17653be0fc867cc238e85b4"

  url "https://github.com/storytold/loopcraft/releases/download/v#{version}/loopcraft-#{version}-macos-#{arch}-nightly.zip"
  name "LoopCraft"
  desc "Music production studio and beat maker"
  homepage "https://github.com/storytold/loopcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-nightly(?:\.\d+)+\.g\h+)$/i)
  end

  depends_on :macos

  app "LoopCraft Nightly.app"

  zap trash: "~/Library/Application Support/ai.storyteller.loopcraft.nightly"
end
