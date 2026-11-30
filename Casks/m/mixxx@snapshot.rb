cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "f33099691b4fc670643029f7e22e4b33d3caaf8afc7c86e9dcdc1fb3f007ce70",
         intel: "d565623fcc663ad21b83d890b81a6f0046fcf64482246d43992d53c3d80c706c"

  on_arm do
    version "2.7-alpha-457-g703ea9e4c4"
  end
  on_intel do
    version "2.7-alpha-457-g703ea9e4c4"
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
