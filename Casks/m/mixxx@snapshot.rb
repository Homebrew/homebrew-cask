cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "7845121cf24832637671dc89254b7b25286e2a0da1628392f9112207fb59eb46",
         intel: "d563c8cb04df2017684fb92c6286e71b2a5e54d73a27078e9094a703409b4119"

  on_arm do
    version "2.7-alpha-454-g1a79b8ff07"
  end
  on_intel do
    version "2.7-alpha-454-g1a79b8ff07"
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
