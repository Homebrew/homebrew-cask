cask "loopcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1-nightly.20261228.52258744083.1.g935e5c0e2d60"
  sha256 arm:   "f86a6f88b8a6eb8742e1cd39f1af3a9e8b3399ae0a88d3c6675d689decdc0597",
         intel: "fe5f6207f4edeabaf0d9c69b4dc6f7e9a46816bbac70cac4c092311973663089"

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
