cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "c65c71ec5854cee81b8394e6321f46835e5e0b986f3d53b68b82ae041953c480",
         intel: "7c2cc4c2cb9e64cd51dc5b49991d2a4f338fe456f0d8cb8267c0f616d729dd44"

  on_arm do
    version "2.7-alpha-461-g9021282efb"
  end
  on_intel do
    version "2.7-alpha-461-g9021282efb"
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
