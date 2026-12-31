cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.44.1"
  sha256 arm:   "4ded4a983c3595eb6453c69033980bd70a8dfd2d415f7f5a1c532178760f25cf",
         intel: "b81023749cde9decb1072352e068134f059e9cbbf6fc8e27018c7d4cfd33692f"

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
