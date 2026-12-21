cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "da484d6e5709656619beb01eca4aa3d4efbdba35e433f0f139e1ec7ba99b26aa",
         intel: "973391b2ffdca024e8f9bf487303e62e148af4173e29577d8005afd09eed6054"

  on_arm do
    version "2.7-alpha-474-g1a41440194"
  end
  on_intel do
    version "2.7-alpha-474-g1a41440194"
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
