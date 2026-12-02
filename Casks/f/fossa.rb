cask "fossa" do
  arch arm: "arm64", intel: "amd64"

  version "3.23.0"
  sha256 arm:   "348e32bf245d0d8dbee0b295d8649225db55adf5c19b9a7afad483c05e0b824d",
         intel: "5a76db2ad05d2347a53408bc8368b8a1fe7d5cc1bfaf0e5785dd6905a8735168"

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
