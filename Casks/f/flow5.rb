cask "flow5" do
  version "7.59"
  sha256 "737a80b4c2e94ed1f33401d92e9e3e05be9bbe66af719b5d160b6b184fe35e61"

  url "https://github.com/techwinder/flow5/releases/download/v#{version}/flow5_v#{version}_arm64.dmg"
  name "flow5"
  desc "Potential flow solver for preliminary aerodynamic and hydrofoil design"
  homepage "https://flow5.tech/flow5.html"

  depends_on arch: :arm64
  depends_on :macos

  app "flow5.app"

  zap trash: "~/Library/Preferences/tech.cere-aero.flow5.plist"
end
