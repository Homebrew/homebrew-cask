cask "mixxx" do
  arch arm: "arm", intel: "intel"

  version "2.5.7"
  sha256 arm:   "1b29d72d7cce0848c39291ecd492e26a24dbeabe658d7e04caabdad2aef8fd59",
         intel: "346cb801278c51608ac53f379ca5decb3dd3422db03e24077e03809322bcd6d0"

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
