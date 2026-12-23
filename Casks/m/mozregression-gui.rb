cask "mozregression-gui" do
  version "7.8.0"
  sha256 "511f59b95437d50905499330dab5fb133523c0b62d070f3b73f3c855655fc54b"

  url "https://github.com/mozilla/mozregression/releases/download/#{version}/mozregression-gui.dmg"
  name "mozregression-gui"
  desc "Interactive regression range finder for Firefox and other Mozilla products"
  homepage "https://mozilla.github.io/mozregression/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "mozregression GUI.app"

  uninstall launchctl: "application.mozregression",
            signal:    ["TERM", "mozregression GUI"]

  zap trash: "~/Library/Preferences/org.mozilla.mozregression-gui.plist"
end
