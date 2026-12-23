cask "r-rig-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.1"
  sha256 arm:   "fd13b31e2d09fd6dc5dc16f1f9deaabdce1293f05faa3c02b96c62eff1de15b4",
         intel: "67bf588585dc167d7c0ef4fd4bb91f1f5409ea4b290e48f414ed8cef47ff5a3b"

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
