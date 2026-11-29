cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "83be4d90f41dbdb9008bccb7e7e64dece00eb97af2f9167e72b8385a661801a4",
         intel: "f60d8aabddca5ccac687aac7174fa7ca318380875e736ed47ebf9a3d30cbde1c"

  on_arm do
    version "2.7-alpha-452-g33978f2a9a"
  end
  on_intel do
    version "2.7-alpha-452-g33978f2a9a"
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
