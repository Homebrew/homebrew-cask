cask "mixxx" do
  arch arm: "arm", intel: "intel"

  version "2.6.1"
  sha256 arm:   "247f0f3bbe957e82db7f332332ffc24c9cf7bc5e9c053fc9d520d9dcb3b630f3",
         intel: "e90271264b514ca683fc7cb5e55114a99ae90fe0d0ae65ff12e42c4a14c69477"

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
