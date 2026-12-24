cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "258129b466d0dc57c9bc1a45bfbf26685d074f08672d33acdc4d5061f43da7b5",
         intel: "254e9071e11fbe09702f8f3855f1c80ce28934d889c543d885ad5c79d6f6f60c"

  on_arm do
    version "2.7-alpha-477-g6c873739ce"
  end
  on_intel do
    version "2.7-alpha-477-g6c873739ce"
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
