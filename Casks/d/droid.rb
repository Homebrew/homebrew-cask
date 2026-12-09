cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.30.0"
  sha256 arm:   "a80bad13b4a9134bde011d5599ceed40de5c368073032412cd788ed24374bc48",
         intel: "dd0d928c51ada13987d44d2cbae06640d8fb1aa322e27e204d51e9104fed10b0"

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
