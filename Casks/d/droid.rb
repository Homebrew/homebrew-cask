cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.25.0"
  sha256 arm:   "e10502f0dec90d5e3e739ce83f5aa3d913e8806a63559eed4017560fb9a37250",
         intel: "0b067d37e9d5a62d7194e955938fff6b3425d625952a43ad19e6dbfbd1dc57af"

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
