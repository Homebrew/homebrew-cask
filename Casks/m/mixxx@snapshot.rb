cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "515bd7968d63b0b8e4db11d55cc3caae06c5c8963747868331608092c9103402",
         intel: "41e0162da1f036d6770e8d18d9529e3266ea6d192b12a17361f3f713dbaf103d"

  on_arm do
    version "2.7-alpha-464-g3eb7d1e32e"
  end
  on_intel do
    version "2.7-alpha-464-g3eb7d1e32e"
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
