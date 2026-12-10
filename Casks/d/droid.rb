cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.31.0"
  sha256 arm:   "3d27bf50832baad35f875168c7debd9cad8673a600322d8a738694fe2b680e85",
         intel: "6439652061dba08405d55d414842fa0b73d75775a1badbf768e4c86dcdfa497d"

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
