cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.38.1"
  sha256 arm:   "f3be6f22fb2e453a7eb49a639923ea04bf63f161da69223ed19924d3d203bdd9",
         intel: "54803231ec888005b9f0e01d746f1dfc63bf9f94b6295737bee5cdaafa2a523c"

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
