cask "modern-csv" do
  version "3.0.1"
  sha256 "7fffc0fe46185016c48085817ec41065485c8ae9f7cb78e470b6d038a76c4d7d"

  url "https://www.moderncsv.com/release/ModernCSV-Mac-v#{version}.dmg"
  name "Modern CSV"
  desc "CSV editor"
  homepage "https://www.moderncsv.com/"

  livecheck do
    url "https://www.moderncsv.com/download-mac"
    strategy :header_match
  end

  depends_on macos: :ventura

  app "Modern CSV.app"

  uninstall quit: "net.galliumdigital.Modern-CSV"

  zap trash: [
    "~/Library/Application Support/Modern CSV",
    "~/Library/Caches/Modern CSV",
    "~/Library/Preferences/Modern CSV",
    "~/Library/Saved Application State/net.galliumdigital.Modern-CSV.savedState",
  ]
end
