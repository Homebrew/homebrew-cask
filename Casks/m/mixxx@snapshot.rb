cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "a724131e4f02998d7ba509cc875a10ebbdd815ec604df43975865f301ea9c841",
         intel: "28d90e25da70f9a57556e4d63be827cce9b4a9bc8b9bf616c3505b6694d5f0a2"

  on_arm do
    version "2.7-alpha-466-g461ee99b2a"
  end
  on_intel do
    version "2.7-alpha-466-g461ee99b2a"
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
