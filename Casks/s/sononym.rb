cask "sononym" do
  arch arm: "-arm64"

  version "1.6.18"
  sha256 arm:   "898c0df23ae97abfc9d2bd715c0391a135ba7834479939f33c5d7795241f73a8",
         intel: "e37a8df5648c51c1b5cd693b36a2c427f5a3b7dd609716fe4a30c2c1422ba477"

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
