cask "turbovnc-viewer" do
  arch arm: "arm64", intel: "x86_64"

  version "3.3.3"
  sha256 arm:   "34b3de1ad99978e84557273aeae96af28bd5abd72e5b91d324916340d153063c",
         intel: "a9d1f23eba0d289beac4db09a2e8a1e378e2552ccc3e4484a2ff5fc5f44ffd10"

  url "https://github.com/TurboVNC/turbovnc/releases/download/#{version}/TurboVNC-#{version}-#{arch}.dmg"
  name "TurboVNC"
  desc "Remote display system"
  homepage "https://www.turbovnc.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  pkg "TurboVNC.pkg"

  uninstall script:  {
              executable: "/opt/TurboVNC/bin/uninstall",
              sudo:       true,
            },
            pkgutil: "com.virtualgl.turbovnc"

  zap :not_required
end
