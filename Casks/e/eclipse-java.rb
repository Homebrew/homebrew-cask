cask "eclipse-java" do
  arch arm: "aarch64", intel: "x86_64"

  version "4.42,2026-12"
  sha256 arm:   "e797246289b8a4941389dec5f29f25fb56de1462e76c24e73cd694407ccfe158",
         intel: "803df680a69e88fc56f6ae3be8fde7544245b3c277dc640fa727ca951c10076e"

  url "https://www.eclipse.org/downloads/download.php?file=/technology/epp/downloads/release/#{version.csv.second}/R/eclipse-java-#{version.csv.second}-R-macosx-cocoa-#{arch}.dmg&r=1"
  name "Eclipse IDE for Java Developers"
  desc "Eclipse IDE for Java developers"
  homepage "https://eclipse.org/"

  livecheck do
    cask "eclipse-ide"
  end

  depends_on :macos

  # Renamed to avoid conflict with other Eclipse.
  app "Eclipse.app", target: "Eclipse Java.app"

  zap trash: [
    "~/.eclipse",
    "~/eclipse-workspace",
    "~/Library/Preferences/epp.package.java.plist",
    "~/Library/Saved Application State/epp.package.java.savedState",
  ]
end
