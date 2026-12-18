cask "cmdr" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.65.0"
  sha256 arm:   "f58711b05f8e536c284125ffedf53a86a034e3eb52365a219edec43311a49ac0",
         intel: "a61767ed9033431f0b3d5a5469436962a26abcea53a3062249ef0d7581b0e151"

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
