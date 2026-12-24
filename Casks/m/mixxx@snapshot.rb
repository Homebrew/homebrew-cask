cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "a39a06624868a46f5f8c0bcec5e7b9e9150a89946108eb49343a065b5165ac12",
         intel: "aaa15252f28381f36dcb3376cfd9115564803f2e5c6deaabe1fef39e8f0f99bf"

  on_arm do
    version "2.7-alpha-479-gd7148f6ed9"
  end
  on_intel do
    version "2.7-alpha-479-gd7148f6ed9"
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
