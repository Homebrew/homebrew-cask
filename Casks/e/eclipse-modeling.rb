cask "eclipse-modeling" do
  arch arm: "aarch64", intel: "x86_64"

  version "4.42,2026-12"
  sha256 arm:   "5b9033219efdf4cdcba346fd212ffc57e165363038ed76dc455291518509948d",
         intel: "12ba80a8e720cd9ee444458d58ab587dac19b65982255a8d1f6c08783bc0cf29"

  url "https://www.eclipse.org/downloads/download.php?file=/technology/epp/downloads/release/#{version.csv.second}/R/eclipse-modeling-#{version.csv.second}-R-macosx-cocoa-#{arch}.dmg&mirror_id=1"
  name "Eclipse Modeling Tools"
  desc "Tools and runtimes for building model-based applications"
  homepage "https://eclipse.org/"

  livecheck do
    cask "eclipse-ide"
  end

  depends_on :macos

  # Renamed to avoid conflict with other Eclipse.
  app "Eclipse.app", target: "Eclipse Modeling.app"

  uninstall quit: "epp.package.modeling"

  zap trash: [
    "~/.eclipse",
    "~/eclipse-workspace",
    "~/Library/Preferences/epp.package.modeling.plist",
  ]
end
