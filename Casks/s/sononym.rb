cask "sononym" do
  arch arm: "-arm64"

  version "1.6.17"
  sha256 arm:   "76337e84ef304595e3a447e33af4c7975ff894f53535fc3fe9de148b116f2630",
         intel: "c32feef0d5d8fb72ee5082b3df0110d9178c705be36dbbb9ba7efb71e656bb31"

  url "https://www.sononym.net/download/Sononym-#{version}#{arch}.dmg"
  name "Sononym"
  desc "AI-powered sample browser for exploring audio samples"
  homepage "https://www.sononym.net/"

  livecheck do
    url :homepage
    regex(/href=.*?Sononym[._-]v?(\d+(?:\.\d+)+)#{arch}\.dmg/i)
  end

  depends_on :macos

  app "Sononym.app"

  zap trash: [
    "~/Library/Application Support/CrashReporter/Sononym_*.plist",
    "~/Library/Application Support/Sononym",
    "~/Library/Logs/DiagnosticReports/Sononym-*.ips",
    "~/Library/Preferences/com.sononym.sononym.plist",
    "~/Library/Saved Application State/com.sononym.sononym.savedState",
  ]
end
