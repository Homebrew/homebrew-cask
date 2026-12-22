cask "orcasheets" do
  arch arm: "arm64", intel: "x86_64"

  version "27.1.3"
  sha256 arm:   "af0f74d611368a73e35369b0e9387f168b2aeaf9d7c492b78adefcf5bb43f67d",
         intel: "5f234dc8f6f72ee42b46dae72ed888e9c0ad1823bf907ffa986107290e33ed0b"

  url "https://github.com/dataorchestration/homebrew-orcasheets/releases/download/#{version}/orcasheets_#{version}_#{arch}.dmg"
  name "OrcaSheets"
  desc "Local-first data analytics"
  homepage "https://orcasheets.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "orcasheets.app"

  zap trash: [
    "~/Library/Application Support/OrcaSheets",
    "~/Library/Caches/ai.orcasheets.OrcaSheets",
    "~/Library/WebKit/ai.orcasheets.OrcaSheets",
  ]
end
