cask "wnd-terminal" do
  version "1.0.927"
  sha256 "b2b88c24d95092d20350b651944c2c8cb2c5b524d059fca9e0b293ea78cedc75"

  url "https://downloads.wndsoftware.com/terminal/v#{version}/WND-Terminal-Mac.dmg"
  name "WND Terminal"
  desc "3270, 5250, and VT terminal emulator for IBM Z, IBM i, and UNIX hosts"
  homepage "https://wndsoftware.com/"

  livecheck do
    url "https://downloads.wndsoftware.com/terminal/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on :macos

  app "WND Terminal.app"

  zap trash: [
    "~/Library/Application Support/com.wndsoftware.terminal",
    "~/Library/Caches/com.wndsoftware.terminal",
    "~/Library/Preferences/com.wndsoftware.terminal.plist",
    "~/Library/WebKit/com.wndsoftware.terminal",
  ]
end
