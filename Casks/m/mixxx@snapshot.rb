cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "0af07589342a8afb40e89a836869bc91711a5d0d0e35d9d848c2cd81499551b8",
         intel: "dad73960a52c9568979cdfbc9f9a06ae5993cb17cd46a50565af555957dedaa8"

  on_arm do
    version "2.7-alpha-458-gc1413b1755"
  end
  on_intel do
    version "2.7-alpha-458-gc1413b1755"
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
