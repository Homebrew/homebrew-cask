cask "orcasheets" do
  arch arm: "arm64", intel: "x86_64"

  version "27.1.2"
  sha256 arm:   "02f450726c2d7363a0c111bdd215963798909bef1dba5081c62d1de548ac7870",
         intel: "9ab44c20d0d7ecd467b5c1839c8ef4af251042573ad156a9867d0436ab84d85b"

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
