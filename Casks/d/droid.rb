cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.36.1"
  sha256 arm:   "cece9fdf91e0fb9ac744060b0a3ec06d8fb53707eefd1549d912c5ac4ebe1826",
         intel: "82769ed1522637b45f967332923ea5ff20a0d415e0b2ca9c1758f1198396c5f0"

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
