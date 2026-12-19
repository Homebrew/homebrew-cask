cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "d4800eb0b3a52cf2fd33c3ed8efc0fb75bccd06aff93cd157d2d91e67baa3058",
         intel: "e49783c4c5207abf4ea43b051622f01c6fd8ba88ac4b306e28aee2e98c827900"

  on_arm do
    version "2.7-alpha-469-gdafef7b3c5"
  end
  on_intel do
    version "2.7-alpha-469-gdafef7b3c5"
  end

  url "https://downloads.mixxx.org/snapshots/main/mixxx-#{version}-macos#{arch}.dmg"
  name "Mixxx"
  desc "Open-source DJ software"
  homepage "https://www.mixxx.org/"

  livecheck do
    url "https://downloads.mixxx.org/snapshots/main/manifest.json"
    strategy :json do |json|
      json.dig("macos-macos#{arch}", "git_describe")
    end
  end

  conflicts_with cask: "mixxx"
  depends_on :macos

  app "Mixxx.app"

  zap trash: [
    "~/Library/Application Scripts/org.mixxx.mixxx",
    "~/Library/Containers/org.mixxx.mixxx",
    "~/Music/Mixxx",
  ]
end
