cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "54925661cdbc1905d4e4cd636e057a46edd821c48275de7bb0f61648a2727c78",
         intel: "f5e5dc24473af3b70f2d0f17ccf6fcb1f61d19cf472e91197cf1855da2fda02a"

  on_arm do
    version "2.7-alpha-456-geeb03d8765"
  end
  on_intel do
    version "2.7-alpha-456-geeb03d8765"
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
