cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.24.0"
  sha256 arm:   "7ce3331935f007009fc92225ee5c4d7c627c3a3d582080372de19167c0386184",
         intel: "b52c375c57dc6dfc7bf6cdb533b47c0d22e3590a738d2489293e7e2d6b378346"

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
