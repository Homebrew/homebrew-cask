cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "d5221c5febb10f9d0c6acd3acb6c6a9dd370c8e432e74d344b6760d61869441b",
         intel: "3355371675915c477c271431ecd2d248d4f2765989c859d078027b0b768838e3"

  on_arm do
    version "2.7-alpha-468-g8fabba05ad"
  end
  on_intel do
    version "2.7-alpha-468-g8fabba05ad"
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
