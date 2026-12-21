cask "mixxx" do
  arch arm: "arm", intel: "intel"

  version "2.6.0"
  sha256 arm:   "3ee51a63310277cf73249a4df990ea04725db80822560a6f5b6b28d381bd307c",
         intel: "c2a68d37157eb2ef1e0f065088dc6f9cee080b7aa119224ab236886ac00a22f8"

  url "https://downloads.mixxx.org/releases/#{version}/mixxx-#{version}-macos#{arch}.dmg"
  name "Mixxx"
  desc "Open-source DJ software"
  homepage "https://www.mixxx.org/"

  livecheck do
    url "https://mixxx.org/download/"
    regex(%r{href=.*?/mixxx[._-]v?(\d+(?:\.\d+)+)[._-]macos#{arch}\.dmg}i)
  end

  conflicts_with cask: "mixxx@snapshot"
  depends_on :macos

  app "Mixxx.app"

  zap trash: [
    "~/Library/Application Scripts/org.mixxx.mixxx",
    "~/Library/Containers/org.mixxx.mixxx",
    "~/Music/Mixxx",
  ]
end
