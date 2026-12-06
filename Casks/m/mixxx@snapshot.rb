cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "68f3a614b532d533287c95fcf05f0084944d129e4896c58e38a7c9497fe5e1cb",
         intel: "709b1f90bbd9fb5734bde966515bb363f23f943cb9b6a1532c19ebd3f36ae524"

  on_arm do
    version "2.7-alpha-462-gb4c56cd08c"
  end
  on_intel do
    version "2.7-alpha-462-gb4c56cd08c"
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
