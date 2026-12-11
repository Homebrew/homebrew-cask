cask "cmdr" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.64.0"
  sha256 arm:   "885742ff88b262c74939e4d08383af26651bd86c9b538f42b0fe88e06881ed5a",
         intel: "01c2e004aa5d492de0cfbbf5fe634a05fab7c8edf99e6ebe81417c055cf78493"

  url "https://license.getcmdr.com/download/#{version}/#{arch}"
  name "Cmdr"
  desc "Two-pane file manager"
  homepage "https://getcmdr.com/"

  livecheck do
    url "https://getcmdr.com/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Cmdr.app"
  binary "#{appdir}/Cmdr.app/Contents/Resources/bin/cmdr"

  zap trash: [
    "~/Library/Application Scripts/com.veszelovszki.cmdr.finder-extension",
    "~/Library/Application Support/com.veszelovszki.cmdr",
    "~/Library/Caches/com.veszelovszki.cmdr",
    "~/Library/Containers/com.veszelovszki.cmdr.finder-extension",
    "~/Library/Logs/com.veszelovszki.cmdr",
    "~/Library/Preferences/com.veszelovszki.cmdr.plist",
    "~/Library/WebKit/com.veszelovszki.cmdr",
  ]
end
