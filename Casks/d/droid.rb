cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.35.0"
  sha256 arm:   "29c46f707c885ddd1de5f13b4f116f0a706e036cb99d0ff089fcffec014bbd0b",
         intel: "b1737f13d4315f8b87151e5c2a2b2d2055c21954be6be461b245967c56c39ec9"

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
