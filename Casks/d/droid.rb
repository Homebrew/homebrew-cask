cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.37.0"
  sha256 arm:   "3c06c5012a8801d754d0c8e27eec2f4a4322795c316c1a42f317fe1fd6a84330",
         intel: "fe84c3a8d6f9f13971646aa86df1cac99a213d3ef2eeeb9ef540bc27ba85a24e"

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
