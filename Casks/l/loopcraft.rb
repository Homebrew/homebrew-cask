cask "loopcraft" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1-nightly.20261229.52464321107.1.g091f12543ccf"
  sha256 arm:   "23f8d1533166be9f7fc4c62fea442dcb6479b9a6d2a8b50088df63f3e6f08d97",
         intel: "511e23f890b7aabb43411e03c3106a0dd8e9b450a4a553f444ec09422a3de266"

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
