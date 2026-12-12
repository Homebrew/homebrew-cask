cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.33.0"
  sha256 arm:   "bc6c327a4f7a8b35d62016372f848206b60842c458d3d5ecdd1b3402813df83f",
         intel: "248fb737c85c44ed24281935bf418a8accc8cd2e2f1632f77478ef3f974d616f"

  url "https://downloads.factory.ai/factory-cli/releases/#{version}/darwin/#{arch}/droid"
  name "Droid"
  desc "AI-powered software engineering agent by Factory"
  homepage "https://docs.factory.ai/cli/getting-started/overview"

  livecheck do
    url "https://downloads.factory.ai/factory-cli/LATEST"
    regex(/v?(\d+(?:\.\d+)+)/i)
  end

  auto_updates true
  depends_on formula: "ripgrep"
  depends_on :macos

  binary "droid"

  zap trash: [
    "~/.factory",
    "~/.local/bin/droid",
  ]
end
