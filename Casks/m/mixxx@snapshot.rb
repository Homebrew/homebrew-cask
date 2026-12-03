cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "4d64b2a99e8871dd1edda4d541948eb24d55a530f2da0ef1846d72c16a59d074",
         intel: "9203318098ecebbbbf8cc06ae4a479f210f27717065bf2d17720516d31c1d82a"

  on_arm do
    version "2.7-alpha-459-g204e0bfe76"
  end
  on_intel do
    version "2.7-alpha-459-g204e0bfe76"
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
