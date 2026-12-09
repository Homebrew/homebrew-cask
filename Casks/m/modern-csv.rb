cask "modern-csv" do
  version "3.0.2"
  sha256 "e278883ef90574b7054ea6c35b210e8ca03fd3648699469f189d5e4307ced58f"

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
