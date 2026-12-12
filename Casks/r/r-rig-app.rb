cask "r-rig-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.0"
  sha256 arm:   "70c89d72eac97371a80ea390b01fd65fadaf59d2810de5aa45f3f64242f2c125",
         intel: "f2f2a66697eacb91e51134f4acbb060e8e0d6250ebe52a0ca3774f52bdcbee98"

  url "https://github.com/r-lib/rig/releases/download/v#{version}/rig-#{version}-macOS-#{arch}.pkg"
  name "r-rig-app"
  desc "R Installation Manager"
  homepage "https://github.com/r-lib/rig"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  pkg "rig-#{version}-macOS-#{arch}.pkg"

  uninstall pkgutil: "com.gaborcsardi.rig"

  zap :not_required
end
