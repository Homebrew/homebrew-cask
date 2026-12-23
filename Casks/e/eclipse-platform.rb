cask "eclipse-platform" do
  arch arm: "aarch64", intel: "x86_64"

  version "4.42,202611252300"
  sha256 arm:   "aac9a90cba4ddbd968cd83e36da69de5dbf378e30b87a4ad6503eaecfbfdd0e6",
         intel: "e40a3af8e3abdf1c7b98edade038c0aa25b1a19a1f5721caf4ea0d95764abb40"

  url "https://www.eclipse.org/downloads/download.php?file=/eclipse/downloads/drops#{version.major}/R-#{version.csv.first}-#{version.csv.second}/eclipse-SDK-#{version.csv.first}-macosx-cocoa-#{arch}.dmg&mirror_id=1"
  name "Eclipse SDK"
  desc "SDK for the Eclipse IDE"
  homepage "https://eclipse.org/"

  # The download page (https://download.eclipse.org/eclipse/downloads/) uses
  # JavaScript to render download links from a JSON file.
  livecheck do
    url "https://download.eclipse.org/eclipse/downloads/data.json"
    regex(/R-(\d+(?:\.\d+)*)-(\d+)/i)
    strategy :json do |json, regex|
      json["releases"].map do |item|
        match = item["path"]&.match(regex)
        next unless match

        "#{match[1]},#{match[2]}"
      end
    end
  end

  depends_on :macos

  # Renamed to avoid conflict with other Eclipse.
  app "Eclipse.app", target: "Eclipse Platform.app"

  zap trash: [
    "~/.eclipse",
    "~/eclipse-workspace",
    "~/Library/Preferences/org.eclipse.sdk.ide.plist",
  ]
end
