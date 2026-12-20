cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "3a03e71ec8321b2f14843ae8ada44fdfcc86ed4391212ec5672d4d0402778fbf",
         intel: "dad97b0b80d8f15cbaa8363f8f5cc83596b2e1d0146aeeac8cf2e69da8d94151"

  on_arm do
    version "2.7-alpha-473-ge3ea9ee3b4"
  end
  on_intel do
    version "2.7-alpha-473-ge3ea9ee3b4"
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
