cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "1b2b7d5acd22c2468d67a449f05709d27430ea80f80e31cbd9311be249fd3a7a",
         intel: "63ed3451ee8381b934d0ce39c4a55f8b69119e401f4f23cd564f56292d2606f5"

  on_arm do
    version "2.7-alpha-455-ga630ad299a"
  end
  on_intel do
    version "2.7-alpha-455-ga630ad299a"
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
