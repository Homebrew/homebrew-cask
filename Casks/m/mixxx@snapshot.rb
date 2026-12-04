cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "fb6805de84f374978b0951dfc57a166c8e1d548ffa67efb4d1c944545aa78a3f",
         intel: "246cd9fc15bcd37800baebfa19a0b67c38ee15bda4989a8943a8f394c3ed436f"

  on_arm do
    version "2.7-alpha-460-g1708154286"
  end
  on_intel do
    version "2.7-alpha-460-g1708154286"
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
