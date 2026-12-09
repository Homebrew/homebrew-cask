cask "cmdr" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.63.0"
  sha256 arm:   "94b96beacbc4ad01cb00e508ccab27b50bbff23efe8d6e28f3f428d057ce7b55",
         intel: "79e3690628cdb2b6663be749dd8a591edf4541ade7b35623f0fbe5eaac7ac5e0"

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
