cask "mixxx@snapshot" do
  arch arm: "arm", intel: "intel"

  sha256 arm:   "965f7c1ebf4af9af412b7be34b27be12e8dd20c5f723a3dbee5d21af26bb670d",
         intel: "047d496baa7849417bec643975de292c1e586e545dba84d71c5d75dc2ef58d7b"

  on_arm do
    version "2.7-alpha-480-g5e9ecf963b"
  end
  on_intel do
    version "2.7-alpha-480-g5e9ecf963b"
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
