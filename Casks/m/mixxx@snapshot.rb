cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "e4eaa8ba7e3daa66a977be4e0d7dd7e7dc2cbb72fddc5f40341f3922101d14b3",
         intel: "3fd3754ddb9bff2f7b7e460ea89c8f581f88ca033ea5197ad602f905328b81a7"

  on_arm do
    version "2.7-alpha-470-ge5dd8ca453"
  end
  on_intel do
    version "2.7-alpha-470-ge5dd8ca453"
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
