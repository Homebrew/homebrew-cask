cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.34.0"
  sha256 arm:   "2f35ce4fa976f35735499eb94be7fd4ac45d4b96ba514b8c475ab38336268abb",
         intel: "e541638cfacfc11674ea72d0058b6125999c30c3b03bee9663982b665d77acbe"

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
