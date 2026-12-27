cask "rivet" do
  version "1.11.3"
  sha256 "1bce3186f73bbf7d19701321259e425a89707aa2d82f2c1c8c218b93ac12eba0"

  url "https://github.com/Ironclad/rivet/releases/download/app-v#{version}/Rivet.dmg"
  name "Rivet"
  desc "Open-source visual AI programming environment"
  homepage "https://rivet.ironcladapp.com/"

  deprecate! date: "2026-12-26", because: :discontinued

  depends_on :macos

  app "Rivet.app"

  zap trash: [
    "~/Library/Application Support/com.ironcladapp.rivet",
    "~/Library/Caches/com.ironcladapp.rivet",
    "~/Library/WebKit/com.ironcladapp.rivet",
  ]
end
