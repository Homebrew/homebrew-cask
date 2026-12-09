cask "eclipse-dsl" do
  arch arm: "aarch64", intel: "x86_64"

  version "4.42,2026-12"
  sha256 arm:   "a13e1161ec1a1e37ada6c3ea4b1f2da40b1fc8f1398a79291422e089a2a27ea9",
         intel: "90d60bbd262e35d514fba2983e1aadc787887eace80f2feadf9f9af63d60845e"

  url "https://www.eclipse.org/downloads/download.php?file=/technology/epp/downloads/release/#{version.csv.second}/R/eclipse-dsl-#{version.csv.second}-R-macosx-cocoa-#{arch}.dmg&r=1"
  name "Eclipse IDE for Java and DSL Developers"
  desc "Eclipse IDE for Java and DSL developers"
  homepage "https://eclipse.org/"

  livecheck do
    cask "eclipse-ide"
  end

  depends_on :macos

  # Renamed to avoid conflict with other Eclipse.
  app "Eclipse.app", target: "Eclipse DSL.app"

  uninstall quit: "epp.package.dsl"

  zap trash: [
    "~/.eclipse",
    "~/eclipse-workspace",
    "~/Library/Preferences/epp.package.dsl.plist",
  ]
end
