cask "loopcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1-nightly.20261224.51482852615.1.gf1c517b70640"
  sha256 arm:   "a540c400b602ca1dbeaf9324ffc06f532393fe6ec5e2978ac3215b94a57b0d62",
         intel: "cadb0824ac3eea8272b88a6cc934e143eadfd4a911b45ab8652d7f9dca95e223"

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
