cask "loopcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1-nightly.20261224.51526445406.1.gd09ce4e774e9"
  sha256 arm:   "02c83826172ce619e16e5cb406974f4063fee6c4def38026d1cb48e40c0e5462",
         intel: "3c8db6cbc1a801baf2a99aee6263d609e5283d15943083b6bd0ca5b54423555c"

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
