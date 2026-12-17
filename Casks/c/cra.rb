cask "cra" do
  arch intel: "-Intel"

  version "1.0.1"
  sha256 arm:   "bb4f299dd3d50e8a15364c2bb1b2fdac39c8c65bb29803cef01ff6aaa09a6bb9",
         intel: "d62ed42ef1deb1b810fc6bb68937e45a54f77b9ab125765000dc94055cc1565d"

  url "https://github.com/VictorKildahl/cra/releases/download/v#{version}/Cra#{arch}.dmg"
  name "Cra"
  desc "Chromium-based web browser"
  homepage "https://crabrowser.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Cra.app"

  zap trash: [
    "~/Library/Application Support/Cra",
    "~/Library/Caches/Cra",
    "~/Library/Caches/dk.kildahl.cra",
    "~/Library/Caches/dk.kildahl.cra.helper",
    "~/Library/HTTPStorages/dk.kildahl.cra",
    "~/Library/HTTPStorages/dk.kildahl.cra.binarycookies",
    "~/Library/Preferences/dk.kildahl.cra.plist",
    "~/Library/Saved Application State/dk.kildahl.cra.savedState",
    "~/Library/WebKit/dk.kildahl.cra",
  ]
end
