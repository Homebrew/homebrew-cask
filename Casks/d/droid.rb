cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.42.0"
  sha256 arm:   "416abe2074d17205508d9cddca006737baec49d71d50219dd75e82a2a114c755",
         intel: "342944450ef1a92684c1ee48cfe2c78b17a05c21c16514c0218f3a8b01c31728"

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
