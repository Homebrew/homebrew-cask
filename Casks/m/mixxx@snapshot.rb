cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "4285d98703f79230bc75ed114656d793ffb1652aeda9ce39f703b9f206eda316",
         intel: "ae19078838482c0e387b43ec0476cf8833ab713ff651d3166862db84375fa9e2"

  on_arm do
    version "2.7-alpha-471-g4e37c4fc6d"
  end
  on_intel do
    version "2.7-alpha-471-g4e37c4fc6d"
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
