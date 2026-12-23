cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.40.0"
  sha256 arm:   "f04d0180ddc2c05e6db479525216e4cfd94955d8c26c21e2e38bc90db1714722",
         intel: "75bfdb503ec75c412fbe0186ae994860e8fdc4390efabbcde070e22d069eed54"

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
