cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.26.0"
  sha256 arm:   "26291ccc388f9773978fd9c51343ff73b82a9fad86b709d115989c6ccee6a4c7",
         intel: "2499a1a51c677bf43e77ccbfa6e8f5c567483fa84b0efd94956190210e13fae7"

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
