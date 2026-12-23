cask "simpholders" do
  version "3.0.12,2366"
  sha256 "0f74633bd6bd9723063af0be550364882b93fbb5cd67bac6e2066083174e5f0d"

  url "https://simpholders.com/site/assets/files/#{version.csv.second}/simpholders_#{version.csv.first.dots_to_underscores}.dmg"
  name "SimPholders"
  desc "Access utility for iPhone Simulator apps"
  homepage "https://simpholders.com/"

  disable! date: "2026-12-23", because: :no_longer_available

  auto_updates true
  depends_on :macos

  app "simpholders_#{version.csv.first.dots_to_underscores}.app", target: "SimPholders.app"

  zap trash: [
    "~/Library/Application Support/SimPholders",
    "~/Library/Caches/com.kf-interactive.simpholders.SimPholders",
    "~/Library/HTTPStorages/com.kf-interactive.simpholders.SimPholders",
    "~/Library/HTTPStorages/com.kf-interactive.simpholders.SimPholders.binarycookies",
    "~/Library/Preferences/com.kf-interactive.simpholders.SimPholders.plist",
  ]
end
