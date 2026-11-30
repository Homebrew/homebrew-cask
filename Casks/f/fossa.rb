cask "fossa" do
  arch arm: "arm64", intel: "amd64"

  version "3.21.2"
  sha256 arm:   "4b2d2ded3563e542275c5aa20d45d82a85197e8aba03e8520b0beed1ae085227",
         intel: "908a0390c0a7738e4bd262ecb1d50a547e3e46b3a99f3565adb9b8926ad14d21"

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
