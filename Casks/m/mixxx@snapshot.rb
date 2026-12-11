cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "926d2dbf3fb2106fccc98e74c01f9de99e091c7e374bb00f227e42ae74c77ace",
         intel: "c79944cbe20a0b9c4b7adf7ded8a600d34e3eaeef8bafb9d3598c02d8983faee"

  on_arm do
    version "2.7-alpha-465-g9110e86d24"
  end
  on_intel do
    version "2.7-alpha-465-g9110e86d24"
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
