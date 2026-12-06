cask "fossa" do
  arch arm: "arm64", intel: "amd64"

  version "3.24.0"
  sha256 arm:   "804e8f42eb34d41273658af88395b4b1ceeb20f1d44fe8e2fa95ce591c22679b",
         intel: "501d7729c103b09f670edd0f4f717cf2564fa3b28a6a80bd7ba4e754e9087b59"

  url "https://github.com/fossas/fossa-cli/releases/download/v#{version}/fossa_#{version}_darwin_#{arch}.zip"
  name "FOSSA"
  desc "Zero-configuration polyglot dependency analysis tool"
  homepage "https://fossa.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  binary "fossa"

  zap :not_required
end
