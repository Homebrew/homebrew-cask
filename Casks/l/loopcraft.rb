cask "loopcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1-nightly.20261225.51739432259.1.gb8c44d83bc36"
  sha256 arm:   "b865a6bf484215aa0a482500aaf579e49e6b0df1152cf9d0687997047de154f2",
         intel: "e71ed4b11fc4fcbfe228be38b7274758470fdcee7210926c60dae414cb32d235"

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
