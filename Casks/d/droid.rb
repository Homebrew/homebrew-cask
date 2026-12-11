cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.32.4"
  sha256 arm:   "c8c3fa3113920af595b466324cb278e23d79f3daa3fa12767d6da2078e7b61d3",
         intel: "fcf130ba9eb96957556a3f3a17755e1f4abb50495666e65c7c07116d35c39979"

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
