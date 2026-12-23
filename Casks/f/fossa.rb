cask "fossa" do
  arch arm: "arm64", intel: "amd64"

  version "3.24.1"
  sha256 arm:   "1ad368b2b94df2b4e991a44f8648da8be3ab07b198f05e9c13d0c4155c22b830",
         intel: "12ebe9fea29b81f9cbbc8b4deca76d9ff316af9181ee0489ed7ec75e35d96b8b"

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
