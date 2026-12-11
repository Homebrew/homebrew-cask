cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.32.0"
  sha256 arm:   "7dbd30adbdddddff1a358593445e0c6a235a994d8af810d39a5a4af92faebbbc",
         intel: "5eec65b68e22b4e8d24949ce5c709bbf392f6e740c6e9c041ab814cae035b38b"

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
