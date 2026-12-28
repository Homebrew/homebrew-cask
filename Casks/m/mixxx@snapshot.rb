cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "b0f4fdbf1e449ec98e4f54959ba0a9469b1a4181e2f704c7ead93c13d59d1850",
         intel: "32295cd7c777d5ca7384c73665963a0a3b2eb9fdeca0bf3195d5a2bfafb3a42d"

  on_arm do
    version "2.7-alpha-483-gc639375e5b"
  end
  on_intel do
    version "2.7-alpha-483-gc639375e5b"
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
