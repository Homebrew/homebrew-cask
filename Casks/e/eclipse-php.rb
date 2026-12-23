cask "eclipse-php" do
  arch arm: "aarch64", intel: "x86_64"

  version "4.42,2026-12"
  sha256 arm:   "128d9022ba614a3379b6c957e3e4332adc1e906bfb6d2b2f22807a8af5b51bd8",
         intel: "79704faa321549ed7125b552ed77ddc49632796c9656b3a093f2c973299b71d4"

  url "https://www.eclipse.org/downloads/download.php?file=/technology/epp/downloads/release/#{version.csv.second}/R/eclipse-php-#{version.csv.second}-R-macosx-cocoa-#{arch}.dmg&r=1"
  name "Eclipse IDE for PHP Developers"
  desc "Eclipse IDE for PHP developers"
  homepage "https://eclipse.org/"

  livecheck do
    cask "eclipse-ide"
  end

  depends_on :macos

  # Renamed to avoid conflict with other Eclipse.
  app "Eclipse.app", target: "Eclipse PHP.app"

  zap trash: [
    "~/Library/Preferences/epp.package.php.plist",
    "~/Library/Preferences/org.eclipse.platform.ide.plist",
    "~/Library/Saved Application State/org.eclipse.platform.ide.savedState",
  ]
end
