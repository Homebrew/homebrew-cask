cask "amphora" do
  version "0.1.49"
  sha256 "77b1941328d03c9715ba8734eb29f52bb283a3f438f38c80077fe1fff5f7c94a"

  url "https://amphoraformac.com/indir/Amphora-#{version}.dmg"
  name "Amphora"
  desc "Run Windows games from Steam, Epic Games, and GOG on Apple Silicon"
  homepage "https://amphoraformac.com/"

  livecheck do
    url "https://amphoraformac.com/indir/surum.json"
    strategy :json do |json|
      json["surum"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Amphora.app"

  zap trash: [
    "~/Library/Application Support/Amphora",
    "~/Library/Caches/Amphora",
    "~/Library/Caches/app.amphora.Amphora",
    "~/Library/HTTPStorages/app.amphora.Amphora",
    "~/Library/Preferences/app.amphora.Amphora.plist",
    "~/Library/Saved Application State/app.amphora.Amphora.savedState",
  ]
end
