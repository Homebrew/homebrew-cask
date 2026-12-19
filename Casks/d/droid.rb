cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.38.0"
  sha256 arm:   "09481f7917683d67ce021cee756aed724e7a5663163caca61c810be64b86be55",
         intel: "1b1c996921c9df4409b9e62dedb0ce0b15b09e6998980f814069bb902fcd4ced"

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
